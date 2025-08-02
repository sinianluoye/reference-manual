/-
Copyright (c) 2024 Lean FRO LLC. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Author: David Thrane Christiansen
-/

import VersoManual

import Manual.Meta

import Manual.RecursiveDefs

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

open Lean.Elab.Tactic.GuardMsgs.WhitespaceMode

set_option maxRecDepth 1500

/-
#doc (Manual) "Definitions" =>
%%%
tag := "definitions"
%%%


The following commands in Lean are definition-like: {TODO}[Render commands as their name (a la tactic index)]
 * {keyword}`def`
 * {keyword}`abbrev`
 * {keyword}`example`
 * {keyword}`theorem`
 * {keyword}`opaque`

All of these commands cause Lean to {tech key:="elaborator"}[elaborate] a term based on a {tech}[signature].
With the exception of {keywordOf Lean.Parser.Command.example}`example`, which discards the result, the resulting expression in Lean's core language is saved for future use in the environment.
The {keywordOf Lean.Parser.Command.declaration}`instance` command is described in the {ref "instance-declarations"}[section on instance declarations].
-/

#doc (Manual) "定义" =>
%%%
tag := "definitions"
file := "Definitions"
%%%

Lean中以下命令是定义类指令：{TODO}[Render commands as their name (a la tactic index)]
 * {keyword}`def`
 * {keyword}`abbrev`
 * {keyword}`example`
 * {keyword}`theorem`
 * {keyword}`opaque`

所有这些命令都会使Lean基于{tech key:="signature"}[签名]对项进行{tech key:="elaborator"}[繁释]。
除了{keywordOf Lean.Parser.Command.example}`example`会丢弃结果外，在Lean核心语言中得到的表达式都会保存在环境中供将来使用。
{keywordOf Lean.Parser.Command.declaration}`instance`命令在{ref "instance-declarations"}[实例声明一节]中描述。


/-
# Modifiers
%%%
tag := "declaration-modifiers"
%%%

Declarations accept a consistent set of {deftech}_modifiers_, all of which are optional.
Modifiers change some aspect of the declaration's interpretation; for example, they can add documentation or change its scope.
The order of modifiers is fixed, but not every kind of declaration accepts every kind of modifier.
-/

# 修饰符
%%%
tag := "declaration-modifiers"
%%%

声明接受一组一致的{deftech key:="modifiers"}_修饰符_，这些修饰符都是可选的。
修饰符改变声明解释的某些方面；例如，它们可以添加文档或改变其作用域。
修饰符的顺序是固定的，但并非每种声明都接受每种修饰符。

/-
:::syntax declModifiers (open := false) (alias:=Lean.Parser.Command.declModifiers) (title := "Declaration Modifiers")
Modifiers consist of the following, in order, all of which are optional:
 1. a documentation comment,
 2. a list of {tech}[attributes],
 3. namespace control, specifying whether the resulting name is {tech}[private] or {tech}[protected],
 4. the {keyword}`noncomputable` keyword, which exempts a definition from compilation,
 5. the {keyword}`unsafe` keyword, and
 6. a recursion modifier {keyword}`partial` or {keyword}`nonrec`, which disable termination proofs or disallow recursion entirely.
```grammar
$[$_:docComment]?
$[$_:attributes]?
$[$_]?
$[noncomputable]?
$[unsafe]?
$[$_]?
```
:::

{deftech}_Documentation comments_ are used to provide in-source API documentation for the declaration that they modify.
Documentation comments are not, in fact comments: it is a syntax error to put a documentation comment in a position where it is not processed as documentation.
They also occur in positions where some kind of text is required, but string escaping would be onerous, such as the desired messages on the {keywordOf Lean.guardMsgsCmd}`#guard_msgs` command.
-/

:::syntax declModifiers (open := false) (alias:=Lean.Parser.Command.declModifiers) (title := "声明修饰符")
修饰符包含以下内容，按顺序排列，全部可选：
 1. 文档注释，
 2. {tech key:="attributes"}[属性]列表，
 3. 命名空间控制，指定结果名称是{tech key:="private"}[私有]还是{tech key:="protected"}[受保护]的，
 4. {keyword}`noncomputable`关键字，将定义从编译中排除，
 5. {keyword}`unsafe`关键字，以及
 6. 递归修饰符{keyword}`partial`或{keyword}`nonrec`，禁用终止证明或完全禁止递归。
```grammar
$[$_:docComment]?
$[$_:attributes]?
$[$_]?
$[noncomputable]?
$[unsafe]?
$[$_]?
```
:::

{deftech key:="documentation comments"}_文档注释_用于为其修饰的声明提供源内API文档。
文档注释实际上不是注释：将文档注释放在不作为文档处理的位置是语法错误。
它们也出现在需要某种文本但字符串转义会很繁琐的位置，例如{keywordOf Lean.guardMsgsCmd}`#guard_msgs`命令上的期望消息。

/-
:::syntax docComment (open:=false) (title := "Documentation Comments")

Documentation comments are like ordinary block comments, but they begin with the sequence `/--` rather than `/-`; just like ordinary comments, they are terminated with `-/`.

```grammar
/--
...
-/
```
:::

Attributes are an extensible collection of modifiers that associate additional information with declarations.
They are described in a {ref "attributes"}[dedicated section].

If a declaration is marked {deftech key:="private"}[{keyword}`private`], then it is not accessible outside the module in which it is defined.
If it is {keyword}`protected`, then opening its namespace does not bring it into scope.

Functions marked {keyword}`noncomputable` are not compiled and cannot be executed.
Functions must be noncomputable if they use noncomputable reasoning principles such as the axiom of choice or excluded middle to produce data that is relevant to the answer that they return, or if they use features of Lean that are exempted from code generation for efficiency reasons, such as {tech}[recursors].
Noncomputable functions are very useful for specification and reasoning, even if they cannot be compiled and executed.

The {keyword}`unsafe` marker exempts a definition from kernel checking and enables it to access features that may undermine Lean's guarantees.
It should be used with great care, and only with a thorough understanding of Lean's internals.
-/

:::syntax docComment (open:=false) (title := "文档注释")

文档注释类似于普通的块注释，但它们以序列`/--`而不是`/-`开始；就像普通注释一样，它们以`-/`结束。

```grammar
/--
...
-/
```
:::

属性是一个可扩展的修饰符集合，将附加信息与声明关联。
它们在{ref "attributes"}[专门的章节]中描述。

如果声明标记为{deftech key:="private"}[{keyword}`private`]，则在定义它的模块外部无法访问。
如果它是{keyword}`protected`，则打开其命名空间不会将其引入作用域。

标记为{keyword}`noncomputable`的函数不会被编译，无法执行。
如果函数使用选择公理或排中律等不可计算推理原理来产生与其返回答案相关的数据，或者如果它们使用出于效率原因而被排除在代码生成之外的Lean特性（如{tech key:="recursors"}[递归子]），则函数必须是不可计算的。
不可计算函数对于规约和推理非常有用，即使它们无法编译和执行。

{keyword}`unsafe`标记使定义免于内核检查，并使其能够访问可能破坏Lean保证的特性。
应谨慎使用，并且只有在彻底了解Lean内部机制的情况下才使用。


/-
# Headers and Signatures
%%%
tag := "signature-syntax"
%%%

The {deftech}[_header_] of a definition or declaration consists of the constant being declared or defined, if relevant, together with its signature.
The {deftech}_signature_ of a constant specifies how it can be used.
The information present in the signature is more than just the type, including information such as {tech key:="universe parameter"}[universe level parameters] and the default values of its optional parameters.
In Lean, signatures are written in a consistent format in different kinds of declarations.

## Declaration Names

Most headers begin with a {deftech}_declaration name_, which is followed by the signature proper: its parameters and the resulting type.
A declaration name is a name that may optionally include universe parameters.
-/

# 标题和签名
%%%
tag := "signature-syntax"
%%%

定义或声明的{deftech key:="header"}_标题_由被声明或定义的常量（如果相关）及其签名组成。
常量的{deftech key:="signature"}_签名_指定了如何使用它。
签名中的信息不仅仅是类型，还包括诸如{tech key:="universe parameter"}[宇宙层级参数]和其可选参数的默认值等信息。
在Lean中，签名在不同类型的声明中以一致的格式编写。

## 声明名称

大多数标题以{deftech key:="declaration name"}_声明名称_开始，后跟适当的签名：其参数和结果类型。
声明名称是一个可以选择性地包含宇宙参数的名称。

/-
:::syntax declId (open := false) (title := "Declaration Names")
Declaration names without universe parameters consist of an identifier:
```grammar
$_:ident
```

Declaration names with universe parameters consist of an identifier followed by a period and one or more universe parameter names in braces:
```grammar
$_.{$_, $_,*}
```
These universe parameter names are binding occurrences.
:::

Examples do not include declaration names, and names are optional for instance declarations.

## Parameters and Types
%%%
tag := "parameter-syntax"
%%%

After the name, if present, is the header's signature.
The signature specifies the declaration's parameters and type.
-/

:::syntax declId (open := false) (title := "声明名称")
不带宇宙参数的声明名称由标识符组成：
```grammar
$_:ident
```

带宇宙参数的声明名称由标识符后跟一个句点和大括号中的一个或多个宇宙参数名称组成：
```grammar
$_.{$_, $_,*}
```
这些宇宙参数名称是绑定出现。
:::

示例不包括声明名称，实例声明的名称是可选的。

## 参数和类型
%%%
tag := "parameter-syntax"
%%%

名称之后（如果存在）是标题的签名。
签名指定声明的参数和类型。

/-
:::syntax declSig (open := false) (title := "Declaration Signatures")
A signature consists of zero or more parameters, followed by a colon and a type.

```grammar
$_* : $_
```
:::

:::syntax optDeclSig (open := false) (title := "Optional Signatures")
Signatures are often optional.
In these cases, parameters may be supplied even if the type is omitted.
```grammar
$_* $[: $_]?
```
:::


Parameters may have three forms:
 * An identifier, which names a parameter but does not provide a type.
   These parameters' types must be inferred during elaboration.
 * An underscore (`_`), which indicates a parameter that is not accessible by name in the local scope.
   These parameters' types must also inferred during elaboration.
 * A bracketed binder, which may specify every aspect of one or more parameters, including their names, their types, default values, and whether they are explicit, implicit, strictly implicit, or instance-implicit.

## Bracketed Parameter Bindings
%%%
tag := "bracketed-parameter-syntax"
%%%


Parameters other than identifiers or underscores are collectively referred to as {deftech}_bracketed binders_ because every syntactic form for specifying them has some kind of brackets, braces, or parentheses.
All bracketed binders specify the type of a parameter, and most include parameter names.
The name is optional for instance implicit parameters.
Using an underscore (`_`) instead of a parameter name indicates an anonymous parameter.
-/

:::syntax declSig (open := false) (title := "声明签名")
签名由零个或多个参数组成，后跟冒号和类型。

```grammar
$_* : $_
```
:::

:::syntax optDeclSig (open := false) (title := "可选签名")
签名通常是可选的。
在这些情况下，即使省略类型，也可以提供参数。
```grammar
$_* $[: $_]?
```
:::

参数可以有三种形式：
 * 标识符，它命名参数但不提供类型。
   这些参数的类型必须在繁释期间推断。
 * 下划线（`_`），表示在局部作用域中无法按名称访问的参数。
   这些参数的类型也必须在繁释期间推断。
 * 括号绑定器，可以指定一个或多个参数的每个方面，包括它们的名称、类型、默认值，以及它们是显式、隐式、严格隐式还是实例隐式的。

## 括号参数绑定
%%%
tag := "bracketed-parameter-syntax"
%%%

除标识符或下划线之外的参数统称为{deftech key:="bracketed binders"}_括号绑定器_，因为指定它们的每种语法形式都有某种括号、大括号或圆括号。
所有括号绑定器都指定参数的类型，大多数包括参数名称。
对于实例隐式参数，名称是可选的。
使用下划线（`_`）代替参数名称表示匿名参数。


/-
:::syntax bracketedBinder (open := false) (title := "Explicit Parameters")
Parenthesized parameters indicate explicit parameters.
If more than one identifier or underscore is provided, then all of them become parameters with the same type.
```grammar
($x $x* : $t)
```
:::

:::syntax bracketedBinder (title := "Optional and Automatic Parameters")
Parenthesized parameters with a `:=` assign default values to parameters.
Parameters with default values are called {deftech}_optional parameters_.
At a call site, if the parameter is not provided, then the provided term is used to fill it in.
Prior parameters in the signature are in scope for the default value, and their values at the call site are substituted into the default value term.

If a {ref "tactics"}[tactic script] is provided, then the tactics are executed at the call site to synthesize a parameter value; parameters that are filled in via tactics are called {deftech}_automatic parameters_.
```grammar
($x $x* : $t := $e)
```
:::

:::syntax bracketedBinder (title := "Implicit Parameters")
Parameters in curly braces indicate {tech}[implicit] parameters.
Unless provided by name at a call site, these parameters are expected to be synthesized via unification at call sites.
Implicit parameters are synthesized at all call sites.
```grammar
{$x $x* : $t}
```
:::

:::syntax bracketedBinder (title := "Strict Implicit Parameters")
Parameters in double curly braces indicate {tech}[strict implicit] parameters.
`⦃ … ⦄` and `{{ … }}` are equivalent.
Like implicit parameters, these parameters are expected to be synthesized via unification at call sites when they are not provided by name.
Strict implicit parameters are only synthesized at call sites when subsequent parameters in the signature are also provided.

```grammar
⦃$x $x* : $t⦄
```
```grammar
{{$x $x* : $t}}
```

:::

:::syntax bracketedBinder (title := "Instance Implicit Parameters")
Parameters in square brackets indicate {tech}[instance implicit] parameters, which are synthesized at call sites using {tech key:="synthesis"}[instance synthesis].
```grammar
[$[$x :]? $t]
```
:::
-/

:::syntax bracketedBinder (open := false) (title := "显式参数")
括号内的参数表示显式参数。
如果提供了多个标识符或下划线，则它们都成为具有相同类型的参数。
```grammar
($x $x* : $t)
```
:::

:::syntax bracketedBinder (title := "可选和自动参数")
带有`:=`的括号参数为参数分配默认值。
带有默认值的参数称为{deftech key:="optional parameters"}_可选参数_。
在调用点，如果未提供参数，则使用提供的项来填充它。
签名中的先前参数在默认值的作用域内，它们在调用点的值被替换到默认值项中。

如果提供了{ref "tactics"}[策略脚本]，则在调用点执行策略以合成参数值；通过策略填充的参数称为{deftech key:="automatic parameters"}_自动参数_。
```grammar
($x $x* : $t := $e)
```
:::

:::syntax bracketedBinder (title := "隐式参数")
大括号中的参数表示{tech key:="implicit"}[隐式]参数。
除非在调用点按名称提供，否则这些参数预期通过调用点的归一来合成。
隐式参数在所有调用点都会被合成。
```grammar
{$x $x* : $t}
```
:::

:::syntax bracketedBinder (title := "严格隐式参数")
双大括号中的参数表示{tech key:="strict implicit"}[严格隐式]参数。
`⦃ … ⦄`和`{{ … }}`是等价的。
与隐式参数一样，当未按名称提供时，这些参数预期通过调用点的归一来合成。
严格隐式参数仅在签名中的后续参数也被提供时才在调用点合成。

```grammar
⦃$x $x* : $t⦄
```
```grammar
{{$x $x* : $t}}
```

:::

:::syntax bracketedBinder (title := "实例隐式参数")
方括号中的参数表示{tech key:="instance implicit"}[实例隐式]参数，它们在调用点使用{tech key:="synthesis"}[实例合成]来合成。
```grammar
[$[$x :]? $t]
```
:::

/-
The parameters are always in scope in the signature's type, which occurs after the colon.
They are also in scope in the declaration's body, while names bound in the type itself are only in scope in the type.
Thus, parameter names are used twice:
 * As names in the declaration's function type, bound as part of a {tech key:="dependent"}[dependent function type].
 * As names in the declaration's body.
   In function definitions, they are bound by a {keywordOf Lean.Parser.Term.fun}`fun`.

:::example "Parameter Scope"
The signature of {lean}`add` contains one parameter, `n`.
Additionally, the signature's type is {lean}`(k : Nat) → Nat`, which is a function type that includes `k`.
The parameter `n` is in scope in the function's body, but `k` is not.

```lean
def add (n : Nat) : (k : Nat) → Nat
  | 0 => n
  | k' + 1 => 1 + add n k'
```

Like {lean}`add`, the signature of {lean}`mustBeEqual` contains one parameter, `n`.
It is in scope both in the type, where it occurs in a proposition, and in the body, where it occurs as part of the message.
```lean
def mustBeEqual (n : Nat) : (k : Nat) → n = k → String :=
  fun _ =>
    fun
    | rfl => s!"Equal - both are {n}!"

```
:::

The section on {ref "function-application"}[function application] describes the interpretation of {tech key:="optional parameter"}[optional], {tech key:="automatic parameter"}[automatic], {tech}[implicit], and {tech}[instance implicit] parameters in detail.
-/

参数总是在签名类型的作用域内，即出现在冒号之后。
它们也在声明体的作用域内，而在类型本身中绑定的名称仅在该类型的作用域内。
因此，参数名称被使用两次：
 * 作为声明函数类型中的名称，作为{tech key:="dependent"}[依值函数类型]的一部分被绑定。
 * 作为声明体中的名称。
   在函数定义中，它们被{keywordOf Lean.Parser.Term.fun}`fun`绑定。

:::example "参数作用域"
{lean}`add`的签名包含一个参数`n`。
此外，签名的类型是{lean}`(k : Nat) → Nat`，这是一个包含`k`的函数类型。
参数`n`在函数体的作用域内，但`k`不在。

```lean
def add (n : Nat) : (k : Nat) → Nat
  | 0 => n
  | k' + 1 => 1 + add n k'
```

与{lean}`add`一样，{lean}`mustBeEqual`的签名包含一个参数`n`。
它在类型中的作用域内（在命题中出现），也在函数体中的作用域内（作为消息的一部分出现）。
```lean
def mustBeEqual (n : Nat) : (k : Nat) → n = k → String :=
  fun _ =>
    fun
    | rfl => s!"Equal - both are {n}!"

```
:::

{ref "function-application"}[函数应用]一节详细描述了{tech key:="optional parameter"}[可选]、{tech key:="automatic parameter"}[自动]、{tech key:="implicit"}[隐式]和{tech key:="instance implicit"}[实例隐式]参数的解释。

/-
## Automatic Implicit Parameters
%%%
tag := "automatic-implicit-parameters"
%%%


By default, otherwise-unbound names that occur in signatures are converted into implicit parameters when possible
These parameters are called {deftech}_automatic implicit parameters_.
This is possible when they are not in the function position of an application and when there is sufficient information available in the signature to infer their type and any ordering constraints on them.
This process is iterated: if the inferred type for the freshly-inserted implicit parameter has dependencies that are not uniquely determined, then these dependencies are replaced with further implicit parameters.

Implicit parameters that don't correspond to names written in signatures are assigned names akin to those of {tech}[inaccessible] hypotheses in proofs, which cannot be referred to.
They show up in signatures with a trailing dagger (`'✝'`).
This prevents an arbitrary choice of name by Lean from becoming part of the API by being usable as a {tech}[named argument].
-/

## 自动隐式参数
%%%
tag := "automatic-implicit-parameters"
%%%

默认情况下，签名中出现的其他未绑定名称会在可能时转换为隐式参数。
这些参数称为{deftech key:="automatic implicit parameters"}_自动隐式参数_。
当它们不在应用的函数位置，且签名中有足够信息来推断它们的类型和任何排序约束时，这是可能的。
此过程是迭代的：如果新插入的隐式参数的推断类型具有不唯一确定的依赖项，则这些依赖项会被进一步的隐式参数替换。

不对应于签名中编写的名称的隐式参数被分配类似于证明中{tech key:="inaccessible"}[不可访问]假设的名称，无法引用。
它们在签名中以尾随短剑符号（`'✝'`）出现。
这防止了Lean的任意名称选择通过可用作{tech key:="named argument"}[命名参数]而成为API的一部分。

/-
::::leanSection
```lean show:=false
variable {α : Type u} {β : Type v}
```
:::example "Automatic Implicit Parameters"

In this definition of {lean}`map`, {lean}`α` and {lean}`β` are not explicitly bound.
Rather than this being an error, they are converted into implicit parameters.
Because they must be types, but nothing constrains their universes, the universe parameters `u` and `v` are also inserted.
```lean
def map (f : α → β) : (xs : List α) → List β
  | [] => []
  | x :: xs => f x :: map f xs
```

The full signature of {lean}`map` is:
```signature
map.{u, v} {α : Type u} {β : Type v}
  (f : α → β) (xs : List α) :
  List β
```
:::
::::

::::example "No Automatic Implicit Parameters"
-/

::::leanSection
```lean show:=false
variable {α : Type u} {β : Type v}
```
:::example "自动隐式参数"

在{lean}`map`的这个定义中，{lean}`α`和{lean}`β`没有显式绑定。
这不是错误，而是被转换为隐式参数。
因为它们必须是类型，但没有约束它们的宇宙，所以宇宙参数`u`和`v`也被插入。
```lean
def map (f : α → β) : (xs : List α) → List β
  | [] => []
  | x :: xs => f x :: map f xs
```

{lean}`map`的完整签名是：
```signature
map.{u, v} {α : Type u} {β : Type v}
  (f : α → β) (xs : List α) :
  List β
```
:::
::::

::::example "无自动隐式参数"

/-
:::leanSection
```lean show:=false
universe u v
variable {α : Type u} {β : Type v}
```

In this definition, {lean}`α` and {lean}`β` are not explicitly bound.
Because {option}`autoImplicit` is disabled, this is an error:
:::

:::keepEnv
```lean (error := true) (name := noAuto)
set_option autoImplicit false

def map (f : α → β) : (xs : List α) → List β
  | [] => []
  | x :: xs => f x :: map f xs
```

```leanOutput noAuto
unknown identifier 'α'
```
```leanOutput noAuto
unknown identifier 'β'
```
:::


The full signature allows the definition to be accepted:
```lean (keep := false)
set_option autoImplicit false

def map.{u, v} {α : Type u} {β : Type v}
    (f : α → β) :
    (xs : List α) → List β
  | [] => []
  | x :: xs => f x :: map f xs
```

Universe parameters are inserted automatically for parameters without explicit type annotations.
The type parameters' universes can be inferred, and the appropriate universe parameters inserted, even when {option}`autoImplicit` is disabled:
```lean (keep := false)
set_option autoImplicit false

def map {α β} (f : α → β) :
    (xs : List α) → List β
  | [] => []
  | x :: xs => f x :: map f xs
```

::::
-/

:::leanSection
```lean show:=false
universe u v
variable {α : Type u} {β : Type v}
```

在这个定义中，{lean}`α`和{lean}`β`没有显式绑定。
因为{option}`autoImplicit`被禁用，这是一个错误：
:::

:::keepEnv
```lean (error := true) (name := noAuto)
set_option autoImplicit false

def map (f : α → β) : (xs : List α) → List β
  | [] => []
  | x :: xs => f x :: map f xs
```

```leanOutput noAuto
unknown identifier 'α'
```
```leanOutput noAuto
unknown identifier 'β'
```
:::

完整的签名允许定义被接受：
```lean (keep := false)
set_option autoImplicit false

def map.{u, v} {α : Type u} {β : Type v}
    (f : α → β) :
    (xs : List α) → List β
  | [] => []
  | x :: xs => f x :: map f xs
```

对于没有显式类型注释的参数，宇宙参数会自动插入。
即使在{option}`autoImplicit`被禁用时，类型参数的宇宙也可以被推断，并插入适当的宇宙参数：
```lean (keep := false)
set_option autoImplicit false

def map {α β} (f : α → β) :
    (xs : List α) → List β
  | [] => []
  | x :: xs => f x :: map f xs
```

::::



/-
:::::example "Iterated Automatic Implicit Parameters"

:::leanSection
````lean (show := false)
variable (i : Fin n)
````
Given a number bounded by {lean}`n`, represented by the type `Fin n`, an {lean}`AtLeast i` is a natural number paired with a proof that it is at least as large as as `i`.
:::
```lean
structure AtLeast (i : Fin n) where
  val : Nat
  val_gt_i : val ≥ i.val
```

These numbers can be added:
```lean
def AtLeast.add (x y : AtLeast i) : AtLeast i :=
  AtLeast.mk (x.val + y.val) <| by
    cases x
    cases y
    dsimp only
    omega
```

::::paragraph
:::leanSection
````lean (show := false)
variable (i : Fin n)
````
The signature of {lean}`AtLeast.add` requires multiple rounds of automatic implicit parameter insertion.
First, {lean}`i` is inserted; but its type depends on the upper bound {lean}`n` of {lean}`Fin n`.
In the second round, {lean}`n` is inserted, using a machine-chosen name.
Because {lean}`n`'s type is {lean}`Nat`, which has no dependencies, the process terminates.
The final signature can be seen with {keywordOf Lean.Parser.Command.check}`#check`:
:::
```lean (name := checkAdd)
#check AtLeast.add
```
```leanOutput checkAdd
AtLeast.add {n✝ : Nat} {i : Fin n✝} (x y : AtLeast i) : AtLeast i
```
::::

:::::
-/

:::::example "迭代自动隐式参数"

:::leanSection
````lean (show := false)
variable (i : Fin n)
````
给定一个由{lean}`n`界定的数，由类型`Fin n`表示，{lean}`AtLeast i`是一个自然数配对其至少与`i`一样大的证明。
:::
```lean
structure AtLeast (i : Fin n) where
  val : Nat
  val_gt_i : val ≥ i.val
```

这些数可以相加：
```lean
def AtLeast.add (x y : AtLeast i) : AtLeast i :=
  AtLeast.mk (x.val + y.val) <| by
    cases x
    cases y
    dsimp only
    omega
```

::::paragraph
:::leanSection
````lean (show := false)
variable (i : Fin n)
````
{lean}`AtLeast.add`的签名需要多轮自动隐式参数插入。
首先，{lean}`i`被插入；但其类型依赖于{lean}`Fin n`的上界{lean}`n`。
在第二轮中，{lean}`n`被插入，使用机器选择的名称。
因为{lean}`n`的类型是{lean}`Nat`，没有依赖项，所以过程终止。
最终签名可以用{keywordOf Lean.Parser.Command.check}`#check`看到：
:::
```lean (name := checkAdd)
#check AtLeast.add
```
```leanOutput checkAdd
AtLeast.add {n✝ : Nat} {i : Fin n✝} (x y : AtLeast i) : AtLeast i
```
::::

:::::

/-
Automatic implicit parameter insertion takes place after the insertion of parameters due to {tech}[section variables].
Parameters that correspond to section variables have the same name as the corresponding variable, even when they do not correspond to a name written directly in the signature, and disabling automatic implicit parameters has no effect the parameters that correspond to section variables.
However, when automatic implicit parameters are enabled, section variable declarations that contain otherwise-unbound variables receive additional section variables that follow the same rules as those for implicit parameters.

Automatic implicit parameters insertion is controlled by two options.
By default, automatic implicit parameter insertion is _relaxed_, which means that any unbound identifier may be a candidate for automatic insertion.
Setting the option {option}`relaxedAutoImplicit` to {lean}`false` disables relaxed mode and causes only identifiers that consist of a single character followed by zero or more digits to be considered for automatic insertion.

{optionDocs relaxedAutoImplicit}

{optionDocs autoImplicit}
-/

自动隐式参数插入在由于{tech key:="section variables"}[段落变量]插入参数之后进行。
对应于段落变量的参数与对应变量同名，即使它们不对应于直接在签名中编写的名称，禁用自动隐式参数对对应于段落变量的参数没有影响。
但是，当启用自动隐式参数时，包含其他未绑定变量的段落变量声明会接收遵循与隐式参数相同规则的附加段落变量。

自动隐式参数插入由两个选项控制。
默认情况下，自动隐式参数插入是_宽松的_，这意味着任何未绑定的标识符都可能是自动插入的候选者。
将选项{option}`relaxedAutoImplicit`设置为{lean}`false`会禁用宽松模式，仅使由单个字符后跟零个或多个数字组成的标识符被考虑用于自动插入。

{optionDocs relaxedAutoImplicit}

{optionDocs autoImplicit}


/-
::::example "Relaxed vs Non-Relaxed Automatic Implicit Parameters"

Misspelled identifiers or missing imports can end up as unwanted implicit parameters, as in this example:
```lean
inductive Answer where
  | yes
  | maybe
  | no
```
:::keepEnv
```lean  (name := asnwer) (error := true)
def select (choices : α × α × α) : Asnwer →  α
  | .yes => choices.1
  | .maybe => choices.2.1
  | .no => choices.2.2
```
The resulting error message states that the argument's type is not a constant, so dot notation cannot be used in the pattern:
```leanOutput asnwer
invalid dotted identifier notation, expected type is not of the form (... → C ...) where C is a constant
  Asnwer
```
This is because the signature is:
```signature
select.{u_1, u_2}
  {α : Type u_1}
  {Asnwer : Sort u_2}
  (choices : α × α × α) :
  Asnwer → α
```
:::

Disabling relaxed automatic implicit parameters makes the error more clear, while still allowing the type to be inserted automatically:
:::keepEnv
```lean  (name := asnwer2) (error := true)
set_option relaxedAutoImplicit false

def select (choices : α × α × α) : Asnwer →  α
  | .yes => choices.1
  | .maybe => choices.2.1
  | .no => choices.2.2
```
```leanOutput asnwer2
unknown identifier 'Asnwer'
```
:::

Correcting the error allows the definition to be accepted.
:::keepEnv
```lean
set_option relaxedAutoImplicit false

def select (choices : α × α × α) : Answer →  α
  | .yes => choices.1
  | .maybe => choices.2.1
  | .no => choices.2.2
```
:::

Turning off automatic implicit parameters entirely leads to the definition being rejected:
:::keepEnv
```lean (error := true) (name := noauto)
set_option autoImplicit false

def select (choices : α × α × α) : Answer →  α
  | .yes => choices.1
  | .maybe => choices.2.1
  | .no => choices.2.2
```
````leanOutput noauto
unknown identifier 'α'
````
:::
-/

::::example "宽松vs非宽松自动隐式参数"

拼写错误的标识符或缺失的导入最终可能成为不需要的隐式参数，如此例所示：
```lean
inductive Answer where
  | yes
  | maybe
  | no
```
:::keepEnv
```lean  (name := asnwer) (error := true)
def select (choices : α × α × α) : Asnwer →  α
  | .yes => choices.1
  | .maybe => choices.2.1
  | .no => choices.2.2
```
产生的错误消息说明参数的类型不是常量，因此点记号不能在模式中使用：
```leanOutput asnwer
invalid dotted identifier notation, expected type is not of the form (... → C ...) where C is a constant
  Asnwer
```
这是因为签名是：
```signature
select.{u_1, u_2}
  {α : Type u_1}
  {Asnwer : Sort u_2}
  (choices : α × α × α) :
  Asnwer → α
```
:::

禁用宽松自动隐式参数使错误更清晰，同时仍允许类型自动插入：
:::keepEnv
```lean  (name := asnwer2) (error := true)
set_option relaxedAutoImplicit false

def select (choices : α × α × α) : Asnwer →  α
  | .yes => choices.1
  | .maybe => choices.2.1
  | .no => choices.2.2
```
```leanOutput asnwer2
unknown identifier 'Asnwer'
```
:::

纠正错误允许定义被接受。
:::keepEnv
```lean
set_option relaxedAutoImplicit false

def select (choices : α × α × α) : Answer →  α
  | .yes => choices.1
  | .maybe => choices.2.1
  | .no => choices.2.2
```
:::

完全关闭自动隐式参数导致定义被拒绝：
:::keepEnv
```lean (error := true) (name := noauto)
set_option autoImplicit false

def select (choices : α × α × α) : Answer →  α
  | .yes => choices.1
  | .maybe => choices.2.1
  | .no => choices.2.2
```
````leanOutput noauto
unknown identifier 'α'
````
:::
/-
::::

# Definitions

Definitions add a new constant to the global environment as a name that stands for a term.
As part of the kernel's definitional equality, this new constant may be replaced via {tech key:="δ"}[δ-reduction] with the term that it stands for.
In the elaborator, this replacement is governed by the constant's {tech}[reducibility].
The new constant may be {tech key:="universe polymorphism"}[universe polymorphic], in which case occurrences may instantiate it with different universe level parameters.

Function definitions may be recursive.
To preserve the consistency of Lean's type theory as a logic, recursive functions must either be opaque to the kernel (e.g. by {ref "partial-functions"}[declaring them {keyword}`partial`]) or proven to terminate with one of the strategies described in {ref "recursive-definitions"}[the section on recursive definitions].

The headers and bodies of definitions are elaborated together.
If the header is incompletely specified (e.g. a parameter's type or the codomain is missing), then the body may provide sufficient information for the elaborator to reconstruct the missing parts.
However, {tech}[instance implicit] parameters must be specified in the header or as {tech}[section variables].
-/

::::

# 定义

定义将新常量作为代表项的名称添加到全局环境中。
作为内核定义等价的一部分，这个新常量可以通过{tech key:="δ"}[δ-规约]被其所代表的项替换。
在繁释器中，这种替换由常量的{tech key:="reducibility"}[可规约性]控制。
新常量可能是{tech key:="universe polymorphism"}[宇宙多态的]，在这种情况下，出现可以用不同的宇宙层级参数实例化它。

函数定义可能是递归的。
为了保持Lean类型理论作为逻辑的一致性，递归函数必须要么対内核不透明（例如，通过{ref "partial-functions"}[声明它们为{keyword}`partial`]），要么用{ref "recursive-definitions"}[递归定义章节]中描述的策略之一证明终止。

定义的标题和主体一起繁释。
如果标题不完全指定（例如，参数的类型或上域缺失），那么主体可能提供足够的信息让繁释器重构缺失的部分。
但是，{tech key:="instance implicit"}[实例隐式]参数必须在标题中或作为{tech key:="section variables"}[段落变量]指定。

/-
:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.definition (title := "Definitions")
Definitions that use `:=` associate the term on the right-hand side with the constant's name.
The term is wrapped in a {keywordOf Lean.Parser.Term.fun}`fun` for each parameter, and the type is found by binding the parameters in a function type.
Definitions with {keyword}`def` are {tech}[semireducible].

```grammar
$_:declModifiers
def $_ $_ := $_
```

Definitions may use pattern matching.
These definitions are desugared to uses of {keywordOf Lean.Parser.Term.match}`match`.

```grammar
$_:declModifiers
def $_ $_
  $[| $_ => $_]*
```

Values of structure types, or functions that return them, may be defined by providing values for their fields, following {keyword}`where`:

```grammar
$_:declModifiers
def $_ $_ where
  $_*
```
:::

:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.abbrev (title := "Abbreviations")
Abbreviations are identical to definitions with {keyword}`def`, except they are {tech}[reducible].

```grammar
$_:declModifiers
abbrev $_ $_ := $_
```

```grammar
$_:declModifiers
abbrev $_ $_
  $[| $_ => $_]*
```

```grammar
$_:declModifiers
abbrev $_ $_ where
  $_*
```
:::
-/

:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.definition (title := "定义")
使用`:=`的定义将右侧的项与常量名称关联。
该项被每个参数的{keywordOf Lean.Parser.Term.fun}`fun`包装，类型通过在函数类型中绑定参数找到。
使用{keyword}`def`的定义是{tech key:="semireducible"}[半可规约的]。

```grammar
$_:declModifiers
def $_ $_ := $_
```

定义可以使用模式匹配。
这些定义被脱糖为{keywordOf Lean.Parser.Term.match}`match`的使用。

```grammar
$_:declModifiers
def $_ $_
  $[| $_ => $_]*
```

结构类型的值或返回它们的函数可以通过在{keyword}`where`之后提供其字段的值来定义：

```grammar
$_:declModifiers
def $_ $_ where
  $_*
```
:::

:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.abbrev (title := "缩写")
缩写与使用{keyword}`def`的定义相同，除了它们是{tech key:="reducible"}[可规约的]。

```grammar
$_:declModifiers
abbrev $_ $_ := $_
```

```grammar
$_:declModifiers
abbrev $_ $_
  $[| $_ => $_]*
```

```grammar
$_:declModifiers
abbrev $_ $_ where
  $_*
```
:::


/-
{deftech}_Opaque constants_ are defined constants that are not subject to {tech key:="δ"}[δ-reduction] in the kernel.
They are useful for specifying the existence of some function.
Unlike {tech}[axioms], opaque declarations can only be used for types that are inhabited, so they do not risk introducing inconsistency.
Also unlike axioms, the inhabitant of the type is used in compiled code.
The {attr}`implemented_by` attribute can be used to instruct the compiler to emit a call to some other function as the compilation of an opaque constant.

:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.opaque (title := "Opaque Constants")
Opaque definitions with right-hand sides are elaborated like other definitions.
This demonstrates that the type is inhabited; the inhabitant plays no further role.
```grammar
$_:declModifiers
opaque $_ $_ := $_
```

Opaque constants may also be specified without right-hand sides.
The elaborator fills in the right-hand side by synthesizing an instance of {name}`Inhabited`, or {name}`Nonempty` if that fails.
```grammar
$_:declModifiers
opaque $_ $_
```
:::
-/

{deftech key:="opaque constants"}_不透明常量_是不在内核中受{tech key:="δ"}[δ-规约]约束的已定义常量。
它们对于指定某个函数的存在性很有用。
与{tech key:="axioms"}[公理]不同，不透明声明只能用于有居留的类型，因此不会引入不一致性的风险。
同样与公理不同，类型的居留被用于编译代码中。
{attr}`implemented_by`属性可用于指示编译器发出对某个其他函数的调用作为不透明常量的编译。

:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.opaque (title := "不透明常量")
带有右侧的不透明定义像其他定义一样繁释。
这证明了类型是有居留的；居留不再起进一步作用。
```grammar
$_:declModifiers
opaque $_ $_ := $_
```

不透明常量也可以在没有右侧的情况下指定。
繁释器通过合成{name}`Inhabited`的实例来填充右侧，如果失败则使用{name}`Nonempty`。
```grammar
$_:declModifiers
opaque $_ $_
```
:::

/-
# Theorems

:::paragraph
Because {tech}[propositions] are types whose inhabitants count as proofs, {deftech}[theorems] and definitions are technically very similar.
However, because their use cases are quite different, they differ in many details:

* The theorem statement must be a proposition.
  The types of definitions may inhabit any {tech}[universe].
* A theorem's header (that is, the theorem statement) is completely elaborated before the body is elaborated.
  Section variables only become parameters to the theorem if they (or their dependents) are mentioned in the header.
  This prevents changes to a proof from unintentionally changing the the theorem statement.
* Theorems are {tech}[irreducible] by default.
  Because all proofs of the same proposition are {tech key:="definitional equality"}[definitionally equal], there few reasons to unfold a theorem.
:::

Theorems may be recursive, subject to the same conditions as {ref "recursive-definitions"}[recursive function definitions].
However, it is more common to use tactics such as {tactic}`induction` or {tactic}`fun_induction` instead.
-/

# 定理

:::paragraph
因为{tech key:="propositions"}[命题]是其居留算作证明的类型，{deftech key:="theorems"}[定理]和定义在技术上非常相似。
然而，由于它们的用例非常不同，它们在许多细节上有所不同：

* 定理陈述必须是命题。
  定义的类型可以居留在任何{tech key:="universe"}[宇宙]中。
* 定理的标题（即定理陈述）在主体繁释之前完全繁释。
  段落变量只有在标题中提及它们（或其依赖项）时才成为定理的参数。
  这防止了証明的更改意外地更改定理陈述。
* 定理默认是{tech key:="irreducible"}[不可规约的]。
  因为同一命题的所有证明都是{tech key:="definitional equality"}[定义等价的]，所以很少有理由展开定理。
:::

定理可以是递归的，受与{ref "recursive-definitions"}[递归函数定义]相同的条件约束。
但是，更常见的是使用策略如{tactic}`induction`或{tactic}`fun_induction`。

/-
:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.theorem (title := "Theorems")
The syntax of theorems is like that of definitions, except the codomain (that is, the theorem statement) in the signature is mandatory.
```grammar
$_:declModifiers
theorem $_ $_ := $_
```

```grammar
$_:declModifiers
theorem $_ $_
  $[| $_ => $_]*
```

```grammar
$_:declModifiers
theorem $_ $_ where
  $_*
```
:::



# Example Declarations

An {deftech}[example] is an anonymous definition that is elaborated and then discarded.
Examples are useful for incremental testing during development and to make it easier to understand a file.
-/

:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.theorem (title := "定理")
定理的语法与定义类似，除了签名中的上域（即定理陈述）是强制的。
```grammar
$_:declModifiers
theorem $_ $_ := $_
```

```grammar
$_:declModifiers
theorem $_ $_
  $[| $_ => $_]*
```

```grammar
$_:declModifiers
theorem $_ $_ where
  $_*
```
:::

# 示例声明

{deftech key:="example"}_示例_是一个匿名定义，经过繁释后被丢弃。
示例对于开发过程中的增量测试和使文件更容易理解很有用。

/-
:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.example (title := "Examples")
```grammar
$_:declModifiers
example $_:optDeclSig := $_
```

```grammar
$_:declModifiers
example $_:optDeclSig
  $[| $_ => $_]*
```

```grammar
$_:declModifiers
example $_:optDeclSig where
  $_*
```
:::
-/

:::syntax Lean.Parser.Command.declaration alias:=Lean.Parser.Command.example (title := "示例")
```grammar
$_:declModifiers
example $_:optDeclSig := $_
```

```grammar
$_:declModifiers
example $_:optDeclSig
  $[| $_ => $_]*
```

```grammar
$_:declModifiers
example $_:optDeclSig where
  $_*
```
:::



{include 0 Manual.RecursiveDefs}
