# ===----------------------------------------------------------------------=== #
# Copyright (c) 2026, Modular Inc. All rights reserved.
#
# Licensed under the Apache License v2.0 with LLVM Exceptions:
# https://llvm.org/LICENSE.txt
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
# ===----------------------------------------------------------------------=== #

# RUN: %parse-mojo-isolated %s -verify-diagnostics

# 'fn' is an ordinary name (GitHub issue #7682).


def get() -> Int:
    return 1


def fn_as_variable() -> Int:
    var fn = get()
    fn += 1
    return fn


def fn_as_argument(fn: Int) -> Int:
    return fn


def call_fn_argument(fn: def(Int) thin -> Int) -> Int:
    return fn(1)


struct HasFnField:
    var fn: Int


# A function definition spelled with 'fn' still points users at 'def'.
# expected-error @+1 {{'fn' has been removed; use 'def' instead}}
fn spelled_with_fn():
    pass


# An undeclared 'fn', such as one written as a function type, suggests 'def'.
# expected-error @+1 {{use of unknown declaration 'fn'; did you mean 'def'?}}
def fn_spelled_type(f: fn(Int)):
    pass
