const PYODIDE_VERSION = "314.0.8";
const PYODIDE_BASE =
  `https://cdn.jsdelivr.net/pyodide/v${PYODIDE_VERSION}/full/`;

let pyodidePromise = null;

function sendRuntime(status, error) {
  self.postMessage({
    requestId: "__runtime__",
    status,
    ...(error ? { error } : {}),
  });
}

async function getPyodide() {
  if (!pyodidePromise) {
    pyodidePromise = (async () => {
      importScripts(`${PYODIDE_BASE}pyodide.js`);

      if (typeof self.loadPyodide !== "function") {
        throw new Error(
          "Pyodide loader did not become available."
        );
      }

      return await self.loadPyodide({
        indexURL: PYODIDE_BASE,
      });
    })();
  }

  return pyodidePromise;
}

async function executePython(code) {
  const pyodide = await getPyodide();

  await pyodide.loadPackagesFromImports(code);

  const wrapped = `
import sys
import io
import traceback

_mat_stdout = io.StringIO()
_mat_stderr = io.StringIO()

_mat_old_stdout = sys.stdout
_mat_old_stderr = sys.stderr

sys.stdout = _mat_stdout
sys.stderr = _mat_stderr

_mat_result = None
_mat_error = None

try:
    _mat_result = await pyodide.code.eval_code_async(
        ${JSON.stringify("__MAT_CODE__")},
        globals=globals()
    )
except Exception:
    _mat_error = traceback.format_exc()
finally:
    sys.stdout = _mat_old_stdout
    sys.stderr = _mat_old_stderr

(
    _mat_stdout.getvalue(),
    _mat_stderr.getvalue(),
    repr(_mat_result) if _mat_result is not None else "",
    _mat_error or ""
)
`;

  const runnable = wrapped.replace(
    JSON.stringify("__MAT_CODE__"),
    JSON.stringify(code),
  );

  const response =
    await pyodide.runPythonAsync(runnable);

  const values =
    typeof response?.toJs === "function"
      ? response.toJs()
      : response;

  if (typeof response?.destroy === "function") {
    response.destroy();
  }

  const [stdout, stderr, result, error] =
    Array.from(values);

  if (error) {
    throw new Error(error);
  }

  return {
    stdout: stdout || "",
    stderr: stderr || "",
    result: result || "",
  };
}

self.onmessage = async (event) => {
  const message = event.data || {};

  if (message.type === "init") {
    try {
      await getPyodide();
      sendRuntime("ready");
    } catch (error) {
      pyodidePromise = null;

      sendRuntime(
        "error",
        error instanceof Error
          ? error.message
          : String(error),
      );
    }

    return;
  }

  if (message.type === "reset") {
    pyodidePromise = null;

    self.postMessage({
      requestId: message.requestId,
      status: "reset",
    });

    return;
  }

  if (message.type !== "run") {
    return;
  }

  try {
    const output =
      await executePython(message.code);

    self.postMessage({
      requestId: message.requestId,
      status: "result",
      ...output,
    });
  } catch (error) {
    self.postMessage({
      requestId: message.requestId,
      status: "error",
      error:
        error instanceof Error
          ? error.message
          : String(error),
    });
  }
};
