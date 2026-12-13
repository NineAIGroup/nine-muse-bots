# Third-party notices

## pstack (skills/pstack_*)

The `skills/pstack_*` folders are adapted slices of pstack 0.15.51 from
https://github.com/cursor/plugins (path `pstack`, commit
67f6abcbeaa4b549c30f7fd7074424b3f747dcab), including the poteto-mode
playbooks under `skills/pstack_poteto_mode/references/`. pstack is MIT
licensed; its upstream `pstack/LICENSE` reads:

MIT License

Copyright (c) 2026 Lauren Tan

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

## OpenSpec (referenced, not vendored)

OpenSpec is not included in this repository. The setup procedure installs
the pinned CLI `@fission-ai/openspec@2.3.0` from
https://github.com/Fission-AI/openspec, which is MIT licensed
(Copyright (c) 2025 FISSION AI INC; see that repository's `LICENSE`).
`skills/openspec_workflow/` is a thin local wrapper describing how the fleet
uses the CLI; it contains no OpenSpec source.
