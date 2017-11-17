# Create coverage reports on Linux

The script `scripts/gen-gcov-html.sh` is used to generate html code coverage report using LCOV.

To use compile False Profits using `qmake` with `CONFIG+=gcov` arg, build and run
tests, then run the script.

```bash
qmake -r CONFIG+=gcov
make
make check
./scripts/gen-gcov-html.sh
```

*NOTE:* Will not work with shadow builds.

The HTML coverage report will be written in `doc/coverage/`, any existing
data in that folder will be deleted.

The `coverage-gcov-unknown-coverage.txt` generated file contains all the
`*.cpp` and `*.h` files not appearing in the report.