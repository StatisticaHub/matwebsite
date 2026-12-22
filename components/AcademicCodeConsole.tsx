"use client";

import {
  useCallback,
  useEffect,
  useMemo,
  useRef,
  useState,
} from "react";
import type { WebR } from "webr";
import styles from "./AcademicCodeConsole.module.css";

type Language = "python" | "r";

type RuntimeState =
  | "idle"
  | "loading"
  | "ready"
  | "running"
  | "error";

export type AcademicCodeConsoleProps = {
  title?: string;
  instructions?: string;
  defaultLanguage?: Language;
  pythonStarterCode?: string;
  rStarterCode?: string;
  allowPython?: boolean;
  allowR?: boolean;
};

type PythonWorkerResponse = {
  requestId: string;
  status: "ready" | "result" | "error" | "reset";
  stdout?: string;
  stderr?: string;
  result?: string;
  error?: string;
};

const DEFAULT_PYTHON = `numbers = [2, 4, 6, 8]
mean = sum(numbers) / len(numbers)

print("Mean:", mean)
mean
`;

const DEFAULT_R = `numbers <- c(2, 4, 6, 8)
mean_value <- mean(numbers)

print(paste("Mean:", mean_value))
mean_value
`;

function requestId() {
  return `${Date.now()}-${Math.random().toString(36).slice(2)}`;
}

export default function AcademicCodeConsole({
  title = "Interactive coding",
  instructions,
  defaultLanguage = "python",
  pythonStarterCode = DEFAULT_PYTHON,
  rStarterCode = DEFAULT_R,
  allowPython = true,
  allowR = true,
}: AcademicCodeConsoleProps) {
  const availableLanguages = useMemo(() => {
    const values: Language[] = [];

    if (allowPython) values.push("python");
    if (allowR) values.push("r");

    return values;
  }, [allowPython, allowR]);

  const initialLanguage =
    availableLanguages.includes(defaultLanguage)
      ? defaultLanguage
      : availableLanguages[0] || "python";

  const [language, setLanguage] =
    useState<Language>(initialLanguage);

  const [pythonCode, setPythonCode] =
    useState(pythonStarterCode);

  const [rCode, setRCode] =
    useState(rStarterCode);

  const [pythonState, setPythonState] =
    useState<RuntimeState>("loading");

  const [rState, setRState] =
    useState<RuntimeState>("idle");

  const [stdout, setStdout] = useState("");
  const [stderr, setStderr] = useState("");
  const [result, setResult] = useState("");
  const [runtimeError, setRuntimeError] = useState("");

  const pythonWorkerRef =
    useRef<Worker | null>(null);

  const webRRef =
    useRef<WebR | null>(null);

  const rInitPromiseRef =
    useRef<Promise<WebR> | null>(null);

  const pendingPythonRef = useRef(
    new Map<
      string,
      {
        resolve: (value: PythonWorkerResponse) => void;
        reject: (error: Error) => void;
      }
    >(),
  );

  const code =
    language === "python"
      ? pythonCode
      : rCode;

  const runtimeState =
    language === "python"
      ? pythonState
      : rState;

  const clearOutput = useCallback(() => {
    setStdout("");
    setStderr("");
    setResult("");
    setRuntimeError("");
  }, []);

  const createPythonWorker = useCallback(() => {
    if (pythonWorkerRef.current) {
      return pythonWorkerRef.current;
    }

    const worker = new Worker(
      "/python-runtime.worker.js",
      {
        type: "module",
      },
    );

    worker.addEventListener(
      "message",
      (
        event: MessageEvent<PythonWorkerResponse>,
      ) => {
        const message = event.data;

        if (message.requestId === "__runtime__") {
          if (message.status === "ready") {
            setPythonState("ready");
          } else if (message.status === "error") {
            setPythonState("error");
            setRuntimeError(
              message.error ||
                "Python runtime failed to initialise.",
            );
          }

          return;
        }

        const pending =
          pendingPythonRef.current.get(
            message.requestId,
          );

        if (!pending) return;

        pendingPythonRef.current.delete(
          message.requestId,
        );

        if (message.status === "error") {
          pending.reject(
            new Error(
              message.error ||
                "Python execution failed.",
            ),
          );
          return;
        }

        pending.resolve(message);
      },
    );

    worker.addEventListener("error", (event) => {
      setPythonState("error");
      setRuntimeError(
        event.message ||
          "Python worker failed.",
      );
    });

    pythonWorkerRef.current = worker;

    worker.postMessage({
      type: "init",
    });

    return worker;
  }, []);

  const initR = useCallback(async () => {
    if (webRRef.current) {
      return webRRef.current;
    }

    if (!rInitPromiseRef.current) {
      setRState("loading");

      rInitPromiseRef.current = (async () => {
        const { WebR: WebRRuntime } = await import("webr");
        const webR = new WebRRuntime();
        await webR.init();

        webRRef.current = webR;
        setRState("ready");

        return webR;
      })().catch((error) => {
        setRState("error");

        rInitPromiseRef.current = null;

        throw error;
      });
    }

    return rInitPromiseRef.current;
  }, []);

  useEffect(() => {
    if (allowPython) {
      createPythonWorker();

      const timeout = window.setTimeout(() => {
        setPythonState((current) => {
          if (current !== "loading") {
            return current;
          }

          setRuntimeError(
            "Python runtime is taking too long to initialise. Check your connection and try Reset runtime.",
          );

          return "error";
        });
      }, 30000);

      return () => {
        window.clearTimeout(timeout);

        pythonWorkerRef.current?.terminate();
        pythonWorkerRef.current = null;

        pendingPythonRef.current.forEach(
          ({ reject }) => {
            reject(
              new Error(
                "Python runtime was terminated.",
              ),
            );
          },
        );

        pendingPythonRef.current.clear();
      };
    }

    return () => {
      pythonWorkerRef.current?.terminate();
      pythonWorkerRef.current = null;

      pendingPythonRef.current.forEach(
        ({ reject }) => {
          reject(
            new Error(
              "Python runtime was terminated.",
            ),
          );
        },
      );

      pendingPythonRef.current.clear();
    };
  }, [allowPython, createPythonWorker]);

  useEffect(() => {
    if (language === "r" && allowR) {
      void initR().catch((error) => {
        setRuntimeError(
          error instanceof Error
            ? error.message
            : "R runtime failed to initialise.",
        );
      });
    }
  }, [allowR, initR, language]);

  const runPython = useCallback(
    async (source: string) => {
      const worker = createPythonWorker();
      const id = requestId();

      const response =
        await new Promise<PythonWorkerResponse>(
          (resolve, reject) => {
            pendingPythonRef.current.set(
              id,
              {
                resolve,
                reject,
              },
            );

            worker.postMessage({
              type: "run",
              requestId: id,
              code: source,
            });
          },
        );

      return response;
    },
    [createPythonWorker],
  );

  const runR = useCallback(
    async (source: string) => {
      const webR = await initR();

      const shelter = await new webR.Shelter();

      try {
        const capture =
          await shelter.captureR(source, {
            withAutoprint: true,
            captureStreams: true,
            captureConditions: true,
          });

        const output = capture.output || [];

        const standard = output
          .filter(
            (item) =>
              item.type === "stdout",
          )
          .map((item) => item.data)
          .join("\n");

        const errors = output
          .filter(
            (item) =>
              item.type === "stderr",
          )
          .map((item) => item.data)
          .join("\n");

        return {
          stdout: standard,
          stderr: errors,
          result: "",
        };
      } finally {
        shelter.purge();
      }
    },
    [initR],
  );

  const run = useCallback(async () => {
    clearOutput();

    if (language === "python") {
      setPythonState("running");
    } else {
      setRState("running");
    }

    try {
      const response =
        language === "python"
          ? await runPython(pythonCode)
          : await runR(rCode);

      setStdout(response.stdout || "");
      setStderr(response.stderr || "");
      setResult(response.result || "");

      if (language === "python") {
        setPythonState("ready");
      } else {
        setRState("ready");
      }
    } catch (error) {
      const message =
        error instanceof Error
          ? error.message
          : "Execution failed.";

      setRuntimeError(message);

      if (language === "python") {
        setPythonState("error");
      } else {
        setRState("error");
      }
    }
  }, [
    clearOutput,
    language,
    pythonCode,
    rCode,
    runPython,
    runR,
  ]);

  const resetCode = useCallback(() => {
    clearOutput();

    if (language === "python") {
      setPythonCode(pythonStarterCode);
    } else {
      setRCode(rStarterCode);
    }
  }, [
    clearOutput,
    language,
    pythonStarterCode,
    rStarterCode,
  ]);

  const resetRuntime = useCallback(() => {
    clearOutput();

    if (language === "python") {
      pythonWorkerRef.current?.terminate();
      pythonWorkerRef.current = null;

      pendingPythonRef.current.clear();

      setPythonState("loading");
      createPythonWorker();
      return;
    }

    webRRef.current = null;
    rInitPromiseRef.current = null;
    setRState("idle");

    void initR().catch((error) => {
      setRuntimeError(
        error instanceof Error
          ? error.message
          : "R runtime failed to initialise.",
      );
    });
  }, [
    clearOutput,
    createPythonWorker,
    initR,
    language,
  ]);

  const switchLanguage = (
    nextLanguage: Language,
  ) => {
    if (nextLanguage === language) return;

    clearOutput();
    setLanguage(nextLanguage);
  };

  const setCode = (value: string) => {
    if (language === "python") {
      setPythonCode(value);
    } else {
      setRCode(value);
    }
  };

  const statusLabel =
    runtimeState === "idle"
      ? "Not loaded"
      : runtimeState === "loading"
        ? "Loading"
        : runtimeState === "running"
          ? "Running"
          : runtimeState === "error"
            ? "Error"
            : "Ready";

  return (
    <section className={styles.console}>
      <header className={styles.header}>
        <div>
          <span className={styles.eyebrow}>
            MAT Interactive Coding
          </span>

          <h3>{title}</h3>

          {instructions ? (
            <p>{instructions}</p>
          ) : null}
        </div>

        <span
          className={`${styles.status} ${
            styles[
              `status${runtimeState
                .charAt(0)
                .toUpperCase()}${runtimeState.slice(1)}`
            ]
          }`}
        >
          {statusLabel}
        </span>
      </header>

      {availableLanguages.length > 1 ? (
        <div
          className={styles.tabs}
          role="tablist"
          aria-label="Programming language"
        >
          {availableLanguages.map(
            (item) => (
              <button
                key={item}
                type="button"
                role="tab"
                aria-selected={
                  language === item
                }
                className={
                  language === item
                    ? styles.activeTab
                    : styles.tab
                }
                onClick={() =>
                  switchLanguage(item)
                }
              >
                {item === "python"
                  ? "Python"
                  : "R"}
              </button>
            ),
          )}
        </div>
      ) : null}

      <div className={styles.editorHeader}>
        <strong>
          {language === "python"
            ? "Python"
            : "R"}{" "}
          editor
        </strong>

        <span>
          Runs locally in your browser
        </span>
      </div>

      <textarea
        className={styles.editor}
        value={code}
        spellCheck={false}
        aria-label={`${language} code editor`}
        onChange={(event) =>
          setCode(event.target.value)
        }
      />

      <div className={styles.actions}>
        <button
          type="button"
          className={styles.runButton}
          disabled={
            runtimeState === "loading" ||
            runtimeState === "running"
          }
          onClick={() => void run()}
        >
          {runtimeState === "running"
            ? "Running…"
            : "Run code"}
        </button>

        <button
          type="button"
          className={styles.secondaryButton}
          onClick={resetCode}
        >
          Reset code
        </button>

        <button
          type="button"
          className={styles.secondaryButton}
          onClick={resetRuntime}
        >
          Reset runtime
        </button>
      </div>

      <section className={styles.output}>
        <div className={styles.outputHeader}>
          <strong>Output</strong>

          <button
            type="button"
            onClick={clearOutput}
          >
            Clear
          </button>
        </div>

        {runtimeError ? (
          <pre className={styles.error}>
            {runtimeError}
          </pre>
        ) : null}

        {stderr ? (
          <pre className={styles.error}>
            {stderr}
          </pre>
        ) : null}

        {stdout ? (
          <pre>{stdout}</pre>
        ) : null}

        {result ? (
          <pre className={styles.result}>
            {result}
          </pre>
        ) : null}

        {!runtimeError &&
        !stderr &&
        !stdout &&
        !result ? (
          <p className={styles.empty}>
            Run the code to see its output.
          </p>
        ) : null}
      </section>
    </section>
  );
}
