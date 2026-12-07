/// <reference lib="webworker" />

import {
  loadPyodide,
  version as pyodideVersion,
  type PyodideInterface,
} from "pyodide";

type RunMessage = {
  type: "run";
  requestId: string;
  code: string;
};

type ResetMessage = {
  type: "reset";
  requestId: string;
};

type IncomingMessage = RunMessage | ResetMessage;

type RuntimeResponse = {
  requestId: string;
  status: "ready" | "result" | "error" | "reset";
  stdout?: string;
  stderr?: string;
  result?: string;
  error?: string;
};

let pyodidePromise: Promise<PyodideInterface> | null = null;

function getPyodide() {
  if (!pyodidePromise) {
    pyodidePromise = loadPyodide({
      indexURL:
        `https://cdn.jsdelivr.net/pyodide/v${pyodideVersion}/full/`,
    });
  }

  return pyodidePromise;
}

async function executePython(code: string) {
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

  const response = await pyodide.runPythonAsync(runnable);

  const values =
    typeof response?.toJs === "function"
      ? response.toJs()
      : response;

  if (typeof response?.destroy === "function") {
    response.destroy();
  }

  const [stdout, stderr, result, error] = Array.from(values) as string[];

  if (error) {
    throw new Error(error);
  }

  return {
    stdout: stdout || "",
    stderr: stderr || "",
    result: result || "",
  };
}

self.onmessage = async (
  event: MessageEvent<IncomingMessage>,
) => {
  const message = event.data;

  if (message.type === "reset") {
    pyodidePromise = null;

    const response: RuntimeResponse = {
      requestId: message.requestId,
      status: "reset",
    };

    self.postMessage(response);
    return;
  }

  try {
    const output = await executePython(message.code);

    const response: RuntimeResponse = {
      requestId: message.requestId,
      status: "result",
      ...output,
    };

    self.postMessage(response);
  } catch (error) {
    const response: RuntimeResponse = {
      requestId: message.requestId,
      status: "error",
      error:
        error instanceof Error
          ? error.message
          : "Python execution failed.",
    };

    self.postMessage(response);
  }
};

void getPyodide()
  .then(() => {
    self.postMessage({
      requestId: "__runtime__",
      status: "ready",
    } satisfies RuntimeResponse);
  })
  .catch((error) => {
    self.postMessage({
      requestId: "__runtime__",
      status: "error",
      error:
        error instanceof Error
          ? error.message
          : "Python runtime failed to initialise.",
    } satisfies RuntimeResponse);
  });

export {};
