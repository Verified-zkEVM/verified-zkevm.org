namespace VerifiedZkEvmSite

inductive TrackKey where
  | zkVM
  | evm
  | cryptography
  /--
  Tag-only key for resources that belong to no single track. There is no `general` track page and
  no entry in `tracks`, so it is deliberately absent from `trackKeyOfSlug?`: nothing can route to
  it, and `trackInfo!` is never reached with it.
  -/
  | general
deriving BEq, DecidableEq, Inhabited, Repr

def TrackKey.slug : TrackKey → String
  | .zkVM => "zkvm"
  | .evm => "evm"
  | .cryptography => "cryptography"
  | .general => "general"

def TrackKey.title : TrackKey → String
  | .zkVM => "zkVM"
  | .evm => "EVM"
  | .cryptography => "Cryptography"
  | .general => "General"

def TrackKey.path : TrackKey → List String
  | t => ["project", t.slug]

/-- Resolves the slug used in a directive argument to a track that has a page. -/
def trackKeyOfSlug? (slug : String) : Option TrackKey :=
  match slug with
  | "zkvm" => some .zkVM
  | "evm" => some .evm
  | "cryptography" => some .cryptography
  | _ => none

structure TrackInfo where
  key : TrackKey
  summary : String
  focus : String
  /-- Free-text executive summary of the track (status + outcomes), one entry per paragraph. Edit freely. -/
  overview : List String
  verificationGoals : List String
deriving Repr, Inhabited

def tracks : Array TrackInfo := #[
  {
    key := .zkVM
    summary := "Verification of zkVM constraints against the official RISC-V Sail semantics."
    focus := ""
    overview := ["The work on this track included the development of a general purpose Lean backend for Sail,
                  which was subsequently used to verify RISC-V zkVM chips.
                  Concurrent work on this track also served to establish clean, a Lean DSL for constraints,
                  which has been successfully used as an extraction target for constraints generated in Rust and
                  the development of verified constraints and witness generation logic natively verified in Lean.
                  LLZK, a MLIR based compiler toolchain, was also developed as part of the work om this track,
                  supporting the use of SMT based verification tools on a greater number of frontends,
                  and paving the way for a verified compiler toolchain via VeIR."]
    verificationGoals := []
  },
  {
    key := .evm
    summary := "Verification of Ethereum execution guest program deployed on a zkVM correctly implements the EVM specification at the level of the RISC-V instructions."
    focus := ""
    overview := ["With uncertainty regarding client diversity,
                  the status of each client with respect to use with zkVMs
                  and the variance in language specific verification tooling,
                  this track has ultimately focused on the feasibility of implementing an execution guest program
                  with natively verified RISC-V assembly,
                  either via the use of a proof assistant as macro assembler
                  or via verified compilation."]
    verificationGoals := []
  },
  {
    key := .cryptography
    summary := "Formalization of proof system specifications and verification of deployed implementations."
    focus := ""
    overview := ["The work on this track has centered on three related libraries:
                  ArkLib, a library formalizing executable specifications of SNARKs and unlderying mathematics (primarily coding theory);
                  VCV-io, a library formalizing probabilistic computations and program logics for cryptographic games and security proofs;
                  CompPoly, a library implementing computable polynomials, finite field arithmetic and evaluation algorithms which make ArkLib specifications executable.",
                  "Work on these libraries continues beyond this project, and form part of the stack used for the end-to-end specification of leanVM in Lean."]
    verificationGoals := []
  }
]

def trackInfo! (key : TrackKey) : TrackInfo :=
  match tracks.find? (·.key == key) with
  | some info => info
  | none => panic! s!"Missing track data for {repr key}"

structure GrantAward where
  group : String
  relatedTrack : Option TrackKey := none
  title : String
  description : String
  awardedTo : String
  period : Option String := none
  url : Option String := none
  urlLabel : Option String := none
  /-- Additional links as (label, URL) pairs. -/
  extraLinks : List (String × String) := []
  /-- One-line summary of what the grant produced. Populate per grant. -/
  output : Option String := none
deriving Repr

def grants : Array GrantAward := #[
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "OpenVM Formal Verification"
    description := "Intended to support formal verification of OpenVM’s RISC-V constraints against the official Sail semantics in Lean."
    awardedTo := "Axiom"
    period := some "Q4 2025"
    url := some "https://github.com/openvm-org/openvm-fv"
    urlLabel := some "openvm-fv"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Formal Verification of the Brevis Pico RISC-V zkVM"
    description := "Intended to support formal verification of Brevis Pico’s RISC-V constraints against the official Sail semantics in Lean."
    awardedTo := "Nethermind"
    period := some "Q1 2026"
    url := some "https://github.com/NethermindEth/pico-fv"
    urlLabel := some "pico-fv"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "GPU-Accelerated R1CS Witness Generation for LLZK"
    description := "Intended to support GPU-accelerated R1CS witness generation for LLZK using an MLIR-based compiler stack."
    awardedTo := "Fractalyze"
    period := some "Q1 2026"
    url := some "https://github.com/fractalyze/llzk-to-shlo"
    urlLabel := some "llzk-to-shlo"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Improved Proving Infrastructure for RISC-V zkVMs"
    description := "Intended to support Lean infrastructure for verifying SP1’s RISC-V constraints against the official Sail semantics."
    awardedTo := "SP1, Nethermind"
    period := some "Q3 2025, Q1 2026"
    url := some "https://github.com/succinctlabs/sp1-lean"
    urlLabel := some "sp1-lean"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Noir to LLZK compiler"
    description := "Intended to support the development of a compiler from Noir to LLZK via ACIR."
    awardedTo := "Rei Labs"
    period := some "Q1 2026"
    url := some "https://github.com/project-llzk/noir_llzk"
    urlLabel := some "noir_llzk"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Verifying autoprecompiles"
    description := "Intended to support the verification of Powdr Labs' autoprecompiles."
    awardedTo := "Powdr Labs GmbH, Certora"
    period := some "Q4 2025"
    url := some "https://github.com/Certora/powdr-verifier/"
    urlLabel := some "powdr-verifier"
    extraLinks := [("apc-optimizer", "https://github.com/powdr-labs/apc-optimizer")]
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "AVAZAR: Automatic verification tools for zkVM arithmetization"
    description := "Intended to support work on automated verification tools for zkVM arithmetizations."
    awardedTo := "Universidad Complutense de Madrid (Albert Rubio)"
    period := some "Q4 2025"
    url := some "https://github.com/costa-group/avazar"
    urlLabel := some "AVAZAR"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "ZKVM Agnostic Fuzzing"
    description := "Intended to support the development of fuzzing techniques applicable to any RISC-V zkVM."
    awardedTo := "zksecurity"
    period := some "Q3 2025"
    url := some "https://github.com/zksecurity/zkvmblast"
    urlLabel := some "zkvmblast"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "zkBugs 2.0"
    description := "Intended to support an update of zkBugs."
    awardedTo := "zksecurity"
    period := some "Q3 2025"
    url := some "https://bugs.zksecurity.xyz"
    urlLabel := some "zkBugs"
    extraLinks := [("Repository", "https://github.com/zksecurity/zkbugs")]
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Automated Verification of ZK Circuits"
    description := "Intended to support the development of techniques to automatically verify the consistency between witness generation and constraints."
    awardedTo := "Veridise"
    period := some "Q3 2025"
    url := some "https://github.com/project-llzk/LLEQ"
    urlLabel := some "LLEQ"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "ZKarnage: Stress Testing ZK Systems Through Maximum Pain"
    description := "Intended to support work on prover killers."
    awardedTo := "Conner Swann"
    period := some "Q2 2025"
    url := some "https://github.com/yourbuddyconner/zkarnage"
    urlLabel := some "ZKarnage"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Plonky3 in Rocq"
    description := "Intended to support an integration of Plonky3 with Rocq."
    awardedTo := "Formal Land"
    period := some "Q2 2025"
    url := some "https://github.com/formal-land/garden"
    urlLabel := some "Garden"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Plonky3 to Lean"
    description := "Intended to support an integration of Plonky3 with Lean."
    awardedTo := "Nethermind"
    period := some "Q1 2025"
    url := some "https://github.com/NethermindEth/CertiPlonk"
    urlLabel := some "CertiPlonk"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Evaluating Verus for circuits and EVM precompiles"
    description := "Intended to support an evaluation of Verus as a tool to verify representative Rust code."
    awardedTo := "CertiK"
    period := some "Q1 2025"
    url := some "https://github.com/CertiKProject/zkvm-verus"
    urlLabel := some "zkvm-verus"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Better Rocq tactics for modular arithmetic & handling packed integers"
    description := "Intended to support the development of Rocq tactics for handling arithmetic modulo and packed integers."
    awardedTo := "CertiK"
    period := some "Q1 2025"
    url := some "https://github.com/CertiKProject/rocq_zkvm_tactics"
    urlLabel := some "rocq_zkvm_tactics"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "cLean"
    description := "Intended to support the development of a Lean DSL aimed at writing AIR circuits directly in Lean."
    awardedTo := "zkSecurity"
    period := some "Q4 2025"
    url := some "https://github.com/Verified-zkEVM/clean"
    urlLabel := some "Repository"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "LLZK"
    description := "Intended to support the development of LLZK, a family of MLIR dialects for circuits."
    awardedTo := "Veridise"
    period := some "Q4 2024, Q4 2025"
    url := some "https://github.com/project-llzk/llzk-lib"
    urlLabel := some "llzk-lib"
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "Lean backend for Sail"
    description := "Intended to support a Lean backend for Sail so that the official RISC-V Sail specification can be extracted to Lean."
    awardedTo := "University of Cambridge, Galois, Lindy Labs (first grant only)"
    period := some "Q1 2025, Q3 2025"
    url := some "https://github.com/rems-project/sail"
    urlLabel := some "Sail"
    extraLinks := [("lean-sail", "https://github.com/rems-project/lean-sail")]
  },
  {
    group := "zkVM Track"
    relatedTrack := some .zkVM
    title := "zkLean"
    description := "Intended to support a Lean DSL for constraints and its integration with LLZK."
    awardedTo := "Galois"
    period := some "Q1 2025, Q3 2025"
    url := some "https://github.com/Verified-zkEVM/zkLean"
    urlLabel := some "zkLean"
  },
  {
    group := "EVM Track"
    relatedTrack := some .evm
    title := "evm-asm"
    description := "Intended to support the development of formally verified Ethereum execution guest programs for zkVMs, exploring macro assembly in Lean and verified compilation."
    awardedTo := "zkSecurity"
    period := some "Q2 2026"
    url := some "https://github.com/Verified-zkEVM/evm-asm"
    urlLabel := some "evm-asm"
    extraLinks := [("stateless-pancaketh", "https://github.com/flamingoponderado/stateless-pancaketh")]
  },
  {
    group := "EVM Track"
    relatedTrack := some .evm
    title := "Certified compilation"
    description := "Intended to support research on certified compilation methods in the Rocq ecosystem together with tools for high-assurance cryptography."
    awardedTo := "Aarhus University"
    period := some "Q4 2024"
  },
  {
    group := "EVM Track"
    relatedTrack := some .evm
    title := "Development of an EVM in Rocq"
    description := "Intended to support the development of a canonical, maintainable, and validated EVM specification in Rocq."
    awardedTo := "KTH Royal Institute of Technology"
    period := some "Q4 2024"
  },
  {
    group := "EVM Track"
    relatedTrack := some .evm
    title := "Verification of revm and Lean backend for K"
    description := "Intended to support verification of revm compiled to RISC-V against KEVM together with development of a Lean backend for K."
    awardedTo := "Runtime Verification"
    period := some "Q4 2024"
    url := some "https://github.com/runtimeverification/zkevm-harness"
    urlLabel := some "zkevm-harness"
    extraLinks := [
      ("evm-equivalence", "https://github.com/runtimeverification/evm-equivalence"),
      ("klean", "https://github.com/runtimeverification/k/tree/master/pyk/src/pyk/klean")
    ]
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "The recursive extraction problem"
    description := "Intended to support research on the recursive extraction problem in proof systems."
    awardedTo := "Cornell University"
    period := some "Q4 2025"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "Formalising proximity generators"
    description := "Intended to support the formalization of proximity generators and related properties in ArkLib."
    awardedTo := "Katerina Hristova"
    period := some "Q1 2026"
    url := some "https://github.com/Verified-zkEVM/ArkLib"
    urlLabel := some "ArkLib"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "CompPoly P2 roadmap"
    description := "Intended to support Phase 2 of CompPoly’s roadmap, including fast field arithmetic, polynomial operations, exponentiation, multilinear transforms, and error-correcting interpolation."
    awardedTo := "Formal Land, zkSecurity, Dimitris Mitsios, Runtime Verification"
    period := some "Q2 2026"
    url := some "https://github.com/Verified-zkEVM/CompPoly"
    urlLabel := some "CompPoly"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "Protocol IR"
    description := "Intended to support the development of an intermediate representation and compiler for zero-knowledge protocols, enabling protocol checks, generation of prover and verifier programs, and security analysis."
    awardedTo := "Wonjae Choi"
    period := some "Q2 2026"
    url := some "https://github.com/zkcompiler/zkc"
    urlLabel := some "zkc"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "Rust Verification Through Lean 4 Tooling"
    description := "Intended to support investigation into Lean 4 based formal verification of Rust components used in zkEVM and zkVM stacks."
    awardedTo := "Runtime Verification"
    period := some "Q4 2025"
    url := some "https://github.com/Verified-zkEVM/rust-lean"
    urlLabel := some "rust-lean"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "STIR & WHIR constructions in ArkLib"
    description := "Intended to support the addition of executable specifications for STIR and WHIR in ArkLib."
    awardedTo := "Nethermind"
    period := some "Q4 2025"
    url := some "https://github.com/Verified-zkEVM/ArkLib"
    urlLabel := some "ArkLib"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "Fiat-Shamir specification and review"
    description := "Intended to support the development, formal verification, and technical review of a Fiat-Shamir specification based on duplex sponges."
    awardedTo := "Article 12, LLC (Michele Orrù), Alessandro Chiesa, Chung Thai Nguyen"
    period := some "Q4 2025, Q2 2026"
    url := some "https://github.com/Verified-zkEVM/ArkLib"
    urlLabel := some "ArkLib"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "Bluebell"
    description := "Intended to support implementation of the Bluebell program logic in Lean for use in ArkLib."
    awardedTo := "Nethermind"
    period := some "Q3 2025"
    url := some "https://github.com/Verified-zkEVM/iris-lean"
    urlLabel := some "iris-lean"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "AI proofs in ArkLib"
    description := "Intended to support experiments in using Logical Intelligence's AI tools for proofs in ArkLib."
    awardedTo := "Logical Intelligence"
    period := some "Q3 2025"
    url := some "https://github.com/Verified-zkEVM/ArkLib"
    urlLabel := some "ArkLib"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "Binius in ArkLib"
    description := "Intended to support the formalization of Binius in ArkLib."
    awardedTo := "Chung Thai Nguyen"
    url := some "https://github.com/Verified-zkEVM/ArkLib"
    urlLabel := some "ArkLib"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "Blueprint STIR and WHIR in ArkLib"
    description := "Intended to support development of a blueprint for STIR and WHIR security theorems in ArkLib."
    awardedTo := "Least Authority"
    period := some "Q1 2025"
    url := some "https://github.com/Verified-zkEVM/ArkLib"
    urlLabel := some "ArkLib"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "Blueprint for FRI & Coding Theory prerequisites in ArkLib"
    description := "Intended to support development of a blueprint for FRI and coding theory prerequisites in ArkLib."
    awardedTo := "Nethermind"
    period := some "Q1 2025"
    url := some "https://github.com/Verified-zkEVM/ArkLib"
    urlLabel := some "ArkLib"
  },
  {
    group := "Cryptography Track"
    relatedTrack := some .cryptography
    title := "ArkLib"
    description := "Intended to support development of ArkLib, a library of formalized proof systems in Lean, together with work on VCVio."
    awardedTo := "Quang Dao, Devon Tuma, zkSecurity"
    period := some "Q4 2024"
    url := some "https://github.com/Verified-zkEVM/ArkLib"
    urlLabel := some "ArkLib"
  },
  {
    group := "General Tooling"
    title := "VeIR"
    description := "Intended to support the development of VeIR, a compiler infrastructure in Lean that combines an MLIR-style design with formal verification."
    awardedTo := "University of Cambridge"
    period := some "Q3 2025, Q3 2026"
    url := some "https://github.com/opencompl/veir/"
    urlLabel := some "VeIR"
  },
  {
    group := "General Tooling"
    title := "Lean backend for hax"
    description := "Intended to support development of a Lean backend for hax."
    awardedTo := "Cryspen"
    period := some "Q2 2025, Q4 2025"
    url := some "https://github.com/cryspen/hax"
    urlLabel := some "hax"
  },
  {
    group := "Events"
    title := "HACS"
    description := "Support for the High Assurance Crypto Software workshops in 2025 and 2026."
    awardedTo := "Aspiration"
    period := some "Q1 2025, Q1 2026"
    url := some "https://www.hacs-workshop.org/data/HACS_2025_Overview.pdf"
    urlLabel := some "HACS 2025"
    extraLinks := [("HACS 2026", "https://www.hacs-workshop.org/data/HACS_2026_Overview.pdf")]
  },
  {
    group := "Events"
    title := "ZKProof events"
    description := "Support for the ZKProof Zurich event, ZKProof 7, and the Verified zkEVM ArkLib Day at ZKProof 8."
    awardedTo := "ZKProofs"
    period := some "Q4 2024, Q1 2025, Q1 2026"
    url := some "https://zkproof.org/verifier"
    urlLabel := some "ZKProof Zurich"
    extraLinks := [
      ("ZKProof 7", "https://zkproof.org/events/zkproof-7-sofia"),
      ("ZKProof 8", "https://zkproof.org/events/zkproof-8-rome/")
    ]
  },
  {
    group := "Community Resources and Education"
    title := "Foundations of Probabilistic Proofs MOOC"
    description := "Intended to support development of a MOOC on the foundations of probabilistic proofs."
    awardedTo := "Algorithmic Security GmbH (Alessandro Chiesa)"
    period := some "Q3 2025"
  },
  {
    group := "Community Resources and Education"
    title := "EthProofs"
    description := "Intended to support continued development of ethproofs.org."
    awardedTo := "Fara Woolf"
    period := some "Q2 2025, Q3 2025"
    url := some "https://github.com/ethproofs/ethproofs"
    urlLabel := some "EthProofs"
  }
]

def grantSectionOrder : List String := [
  "zkVM Track",
  "EVM Track",
  "Cryptography Track",
  "General Tooling",
  "Events",
  "Community Resources and Education"
]

inductive ResourceKind where
  | talk
  | article
  | paper
  | repo
deriving BEq, DecidableEq, Inhabited, Repr

def ResourceKind.title : ResourceKind → String
  | .talk => "Talks and Videos"
  | .article => "Articles"
  | .paper => "Papers"
  | .repo => "Repositories"

def resourceKindOfString? (s : String) : Option ResourceKind :=
  match s with
  | "talk" | "talks" => some .talk
  | "article" | "articles" => some .article
  | "paper" | "papers" => some .paper
  | "repo" | "repos" | "repositories" => some .repo
  | _ => none

structure ResourceItem where
  kind : ResourceKind
  title : String
  url : String
  dateLabel : String := ""
  sourceLabel : String := ""
  blurb? : Option String := none
  trackTags : List TrackKey := []
deriving Repr

def resources : Array ResourceItem := #[
  {
    kind := .talk
    dateLabel := "2026-12-14"
    sourceLabel := "zkSecurity"
    title := "Yoichi Hirai - evm.fast update"
    url := "https://www.youtube.com/watch?v=7_iDZhh4haQ"
    trackTags := [.evm]
  },
  {
    kind := .talk
    dateLabel := "September 2026"
    title := "Devon Tuma - Verifying SP1 constraints with clean"
    url := "https://youtu.be/O6zTEc7Y_yc"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "September 2026"
    title := "Gregor Mitscha-Baude - Ironwood"
    url := "https://www.youtube.com/watch?v=ZE_JTlAMTFg"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "August 2026"
    title := "Giorgio Dell'Immagine - zkGolf"
    url := "https://www.youtube.com/watch?v=9BSzHnkMSVg"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "August 2026"
    sourceLabel := "SBC 2026"
    title := "Alexander Hicks - AI vs QED: formally verifying the stack"
    url := "https://www.youtube.com/watch?v=IY_SfBvejko"
    trackTags := [.general]
  },
  {
    kind := .talk
    dateLabel := "June 2026"
    title := "Raghav Malik - LLZK equivalence checker"
    url := "https://www.youtube.com/watch?v=RUNafYO6qqE"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "June 2026"
    title := "Ian Neal & Daniel Dominguez Alvarez - LLZK verification dialect"
    url := "https://www.youtube.com/watch?v=GGwsm5BiaBM"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "June 2026"
    title := "Ryan Kim - A Verifiable ZK Compiler Stack for Lean"
    url := "https://www.youtube.com/watch?v=A-z2EbiFRk8"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    title := "Ian Neal & Timothy Hoffman - LLZK 1.0"
    url := "https://www.youtube.com/watch?v=XOjWkWeG5QE"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    title := "Mathieu Fehr - Formal Semantics for MLIR dialects"
    url := "https://www.youtube.com/watch?v=6gspW3nNiCc"
    trackTags := [.general]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    sourceLabel := "ZKProof 8"
    title := "Quang Dao - Evolving the foundations of ArkLib"
    url := "https://www.youtube.com/watch?v=2lXCtxk-XxI"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    sourceLabel := "ZKProof 8"
    title := "Julian Sutherland - Reasoning about IOPPs"
    url := "https://www.youtube.com/watch?v=rnSo4dYYzLY"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    sourceLabel := "ZKProof 8"
    title := "Katerina Hristova - Mathematical foundations"
    url := "https://www.youtube.com/watch?v=2Ut6GLOCdJA"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    sourceLabel := "ZKProof 8"
    title := "Derek Sorensen - CompPoly"
    url := "https://www.youtube.com/watch?v=bqSiYJe6N-Q"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    sourceLabel := "ZKProof 8"
    title := "Devon Tuma - VCVio"
    url := "https://www.youtube.com/watch?v=ShcceSuJqxQ"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    sourceLabel := "ZKProof 8"
    title := "James Parker - zkLean: A DSL for ZK statement verification"
    url := "https://www.youtube.com/watch?v=tR2w-xScTtw"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    sourceLabel := "ZKProof 8"
    title := "Gregor Mitscha-Baude - Clean: From verification of circuits to verification of zkVMs"
    url := "https://www.youtube.com/watch?v=Vcj6hjIXwNg"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    sourceLabel := "Lean FRO"
    title := "Bas Spitters - Software Verification in Lean"
    url := "https://www.youtube.com/watch?v=8K_kWJBQ20w"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "May 2026"
    sourceLabel := "Lean FRO"
    title := "Quang Dao - Software Verification in Lean"
    url := "https://www.youtube.com/watch?v=WcOyDCqpN-w"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "April 2026"
    title := "Yoichi Hirai - Your guide to formal verification when machines write Lean proofs"
    url := "https://www.youtube.com/watch?v=ciZZRyN26Dg"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "April 2026"
    title := "Derek Sorensen - Safely Snarkifying Ethereum: Formal Verification and Protocol"
    url := "https://youtu.be/-1FTm10m2V0?si=35z_cKAzvJAqXORK"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "April 2026"
    title := "Luisa Cicolini - Certified Instruction Selection For LLVM IR Through Bitblasting"
    url := "https://www.youtube.com/watch?v=QJHtkyBSxaQ"
    trackTags := [.general]
  },
  {
    kind := .talk
    dateLabel := "April 2026"
    title := "Petar Maksimović - OpenVM and Pico in Lean"
    url := "https://www.youtube.com/watch?v=HVqf8lARdF0"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "March 2026"
    title := "Manuel Puebla - AMO-Lean"
    url := "https://youtu.be/seCiuBS7Eb0?si=k-1aLYl0zQdZtIMo"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "March 2026"
    title := "Eske Nielsen - Peregrine"
    url := "https://www.youtube.com/watch?v=0MI4U-g9Gus"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "February 2026"
    title := "Bas Spitters - SSProve-Lean"
    url := "https://www.youtube.com/watch?v=vM3USOH1yWw"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "February 2026"
    title := "Julian Sutherland - FRI in ArkLib + Yoichi Hirai - Vibe FRI RBR soundness"
    url := "https://youtu.be/tFbTc6fpCNc"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "January 2026"
    title := "Coding Theory in ArkLib"
    url := "https://www.youtube.com/watch?v=K4TqxUznYLo"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "January 2026"
    title := "ArkLib"
    url := "https://youtu.be/4aVI7MS0S4g"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "December 2025"
    title := "Formally Verifying the SP1 RISC-V AIRs"
    url := "https://youtu.be/4VnolGW-iv4"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "November 2025"
    title := "Securing Ethereum: The ZK-EVM Formal Verification Project"
    url := "https://youtu.be/jbCDHb4GMUw?si=O_VArNnHyDZyVp77"
  },
  {
    kind := .talk
    dateLabel := "October 2025"
    title := "Walkthrough of ArkLib"
    url := "https://youtu.be/xmvySCWZwN8?si=HNayiIjqy2G0sMih"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "October 2025"
    title := "Elizaveta Pertseva - Automated Lean Proofs for Every Type"
    url := "https://www.youtube.com/watch?v=qyo3INdLAJk"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "October 2025"
    title := "pq2-05: e2e Formal Verification"
    url := "https://youtu.be/muryYp1ZIO8?si=9LwsDPydNwIO1Vt2"
    trackTags := [.evm]
  },
  {
    kind := .talk
    dateLabel := "October 2025"
    title := "Comparing ZK Constraints - Keccak, Plonky3 - Rust/Rocq"
    url := "https://www.youtube.com/watch?v=53BXAxY7ThQ"
    trackTags := [.evm, .zkVM]
  },
  {
    kind := .talk
    dateLabel := "September 2025"
    title := "LLZK: Open-source infrastructure for secure ZK"
    url := "https://www.youtube.com/watch?v=8vgPLhtwNJU"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "March 2025"
    title := "Formally verifying zk(E)VMs with the Ethereum Foundation"
    url := "https://www.youtube.com/live/L_uz5rH50Sw?si=U_TtFXsHbMr5lpZ9"
  },
  {
    kind := .talk
    dateLabel := "March 2025"
    title := "Towards a verified Jolt zkVM"
    url := "https://www.youtube.com/live/O_bT89JK6_c?si=Sn1BiY__PWRAzoH9"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "March 2025"
    title := "Q1 2025: Cryptography Track update"
    url := "https://youtu.be/1bULK8iFVEo?si=vIQRUPyQDLalVs6c"
    trackTags := [.cryptography]
  },
  {
    kind := .talk
    dateLabel := "March 2025"
    title := "Q1 2025: zkVM Track update"
    url := "https://youtu.be/C2NfJoihXyQ?si=PSjELgJCbwHtRgd6"
    trackTags := [.zkVM]
  },
  {
    kind := .talk
    dateLabel := "March 2025"
    title := "Q1 2025: EVM Track update"
    url := "https://youtu.be/op9LYW9083w?si=IQKjEMRxjA0ktFMK"
    trackTags := [.evm]
  },
  {
    kind := .article
    dateLabel := "November 2026"
    sourceLabel := "Yukon"
    title := "evm.fast competition"
    url := "https://evm.fast"
    trackTags := [.evm]
  },
  {
    kind := .article
    dateLabel := "April 2026"
    sourceLabel := "zkSecurity"
    title := "The Final Form of Software Development"
    url := "https://blog.zksecurity.xyz/posts/end-coding/"
    trackTags := [.general]
  },
  {
    kind := .article
    dateLabel := "January 2026"
    sourceLabel := "zkSecurity"
    title := "Lean4 Formalization of a Simplified Round-by-round Soundness Proof of FRI"
    url := "https://blog.zksecurity.xyz/posts/simple-rbr-fri/"
    trackTags := [.cryptography]
  },
  {
    kind := .article
    dateLabel := "January 2026"
    sourceLabel := "Formal Land"
    title := "Formal verification of the Keccak precompile from Plonky3"
    url := "https://formal.land/blog/2026/01/14/formal-verification-keccak-plonky3"
    trackTags := [.evm, .zkVM]
  },
  {
    kind := .article
    dateLabel := "November 2025"
    sourceLabel := "zkSecurity"
    title := "Comparison of Formal Verification Frameworks for Arithmetic Circuits"
    url := "https://blog.zksecurity.xyz/posts/formal-verification-arithmetic-circuits/"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "November 2025"
    sourceLabel := "Nethermind"
    title := "Formally Verifying Zero-Knowledge Circuits: Introducing CertiPlonk"
    url := "https://www.nethermind.io/blog/formally-verifying-zero-knowledge-circuits-introducing-certiplonk"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "September 2025"
    sourceLabel := "Formal Land"
    title := "Verification of the completeness of an OpenVM chip"
    url := "https://formal.land/blog/2025/09/02/verification-completeness-open-vm-chip"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "August 2025"
    sourceLabel := "Veridise"
    title := "Announcing LLZK: A unified, open-source intermediate representation for zero-knowledge languages"
    url := "https://veridise.com/blog/zero-knowledge/announcing-llzk-a-unified-open-source-intermediate-representation-ir-for-zero-knowledge-languages"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "August 2025"
    sourceLabel := "Formal Land"
    title := "Pretty-printing of Rust ZK constraints"
    url := "https://formal.land/blog/2025/08/26/pretty-printing-rust-constraints"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "August 2025"
    sourceLabel := "Formal Land"
    title := "Formal verification of an OpenVM chip"
    url := "https://formal.land/blog/2025/08/13/verification-of-openvm-branch-eq"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "July 2025"
    sourceLabel := "Formal Land"
    title := "Formal verification of LLZK circuits in Rocq"
    url := "https://formal.land/blog/2025/07/31/llzk-to-rocq-verification"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "July 2025"
    sourceLabel := "Formal Land"
    title := "Semantics for LLZK in Rocq"
    url := "https://formal.land/blog/2025/07/30/llzk-to-rocq-semantics"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "July 2025"
    sourceLabel := "Formal Land"
    title := "Beginning of a formal verification tool for LLZK"
    url := "https://formal.land/blog/2025/07/28/llzk-to-rocq-beginning"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "June 2025"
    sourceLabel := "Formal Land"
    title := "Beginning of translation of OpenVM to Rocq"
    url := "https://formal.land/blog/2025/06/15/beginning-of-openvm-to-rocq"
    trackTags := [.zkVM]
  },
  {
    kind := .article
    dateLabel := "March 2025"
    sourceLabel := "zkSecurity"
    title := "Introducing clean, a formal verification DSL for ZK circuits in Lean4"
    url := "https://blog.zksecurity.xyz/posts/clean"
    trackTags := [.zkVM]
  },
  {
    kind := .paper
    dateLabel := "OOPSLA 2025"
    title := "Certified Decision Procedures for Width-Independent Bitvector Predicates"
    url := "https://dl.acm.org/doi/10.1145/3763148"
    blurb? := some "Siddharth Bhat, Léo Stefanesco, Chris Hughes, Tobias Grosser."
    trackTags := [.evm]
  },
  {
    kind := .paper
    dateLabel := "OOPSLA 2025"
    title := "Interactive Bitvector Reasoning using Verified Bit-Blasting"
    url := "https://dl.acm.org/doi/10.1145/3763167"
    blurb? := some "Henrik Böving, Siddharth Bhat, Luisa Cicolini, Alex Keizer, Léon Frenot, Abdalrhman Mohamed, Léo Stefanesco, Harun Khan, Joshua Clune, Clark Barrett, Tobias Grosser."
    trackTags := [.evm]
  },
  {
    kind := .repo
    title := "Verified-zkEVM"
    url := "https://github.com/Verified-zkEVM"
    blurb? := some "GitHub organization"
  },
  {
    kind := .repo
    title := "Verified-zkEVM/evm-asm"
    url := "https://github.com/Verified-zkEVM/evm-asm"
    blurb? := some "Verified macro assembler building the EVM guest bottom-up from a machine-checked RV64 core (experimental prototype)"
    trackTags := [.evm]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/ArkLib"
    url := "https://github.com/Verified-zkEVM/ArkLib"
    trackTags := [.cryptography]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/CompPoly"
    url := "https://github.com/Verified-zkEVM/CompPoly"
    trackTags := [.evm]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/iris-lean"
    url := "https://github.com/Verified-zkEVM/iris-lean"
    trackTags := [.evm]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/VCVio"
    url := "https://github.com/Verified-zkEVM/VCVio"
    trackTags := [.cryptography]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/clean"
    url := "https://github.com/Verified-zkEVM/clean"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/ExtTreeMapLemmas"
    url := "https://github.com/Verified-zkEVM/ExtTreeMapLemmas"
    trackTags := [.general]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/leanerVM"
    url := "https://github.com/Verified-zkEVM/leanerVM"
  },
  {
    kind := .repo
    title := "Verified-zkEVM/PolyFun"
    url := "https://github.com/Verified-zkEVM/PolyFun"
    trackTags := [.general]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/riscv-zkvm"
    url := "https://github.com/Verified-zkEVM/riscv-zkvm"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/rust-lean"
    url := "https://github.com/Verified-zkEVM/rust-lean"
    trackTags := [.general]
  },
  {
    kind := .repo
    title := "Verified-zkEVM/zkLean"
    url := "https://github.com/Verified-zkEVM/zkLean"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/circom"
    url := "https://github.com/project-llzk/circom"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/llzk-lib"
    url := "https://github.com/project-llzk/llzk-lib"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/llzk-rs"
    url := "https://github.com/project-llzk/llzk-rs"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/llzk-nix-pkgs"
    url := "https://github.com/project-llzk/llzk-nix-pkgs"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/llzk-benchmarks"
    url := "https://github.com/project-llzk/llzk-benchmarks"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/.github"
    url := "https://github.com/project-llzk/.github"
  },
  {
    kind := .repo
    title := "project-llzk/airbender-llzk-frontend"
    url := "https://github.com/project-llzk/airbender-llzk-frontend"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/circom-benchmarks"
    url := "https://github.com/project-llzk/circom-benchmarks"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/clean-llzk-frontend"
    url := "https://github.com/project-llzk/clean-llzk-frontend"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/haloumi"
    url := "https://github.com/project-llzk/haloumi"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/LLEQ"
    url := "https://github.com/project-llzk/LLEQ"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/llzk-interpreter"
    url := "https://github.com/project-llzk/llzk-interpreter"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/llzk-lean"
    url := "https://github.com/project-llzk/llzk-lean"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/llzk-spec"
    url := "https://github.com/project-llzk/llzk-spec"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/noir-benchmarks"
    url := "https://github.com/project-llzk/noir-benchmarks"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "project-llzk/noir_llzk"
    url := "https://github.com/project-llzk/noir_llzk"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "opencompl/veir"
    url := "https://github.com/opencompl/veir"
    blurb? := some "Compiler infrastructure in Lean with MLIR interoperability."
    trackTags := [.general]
  },
  {
    kind := .repo
    title := "Veridise/zirgen-to-llzk"
    url := "https://github.com/Veridise/zirgen-to-llzk"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "NethermindEth/CertiPlonk"
    url := "https://github.com/NethermindEth/CertiPlonk"
    trackTags := [.zkVM]
  },
  {
    kind := .repo
    title := "pirapira/stateless-pancaketh"
    url := "https://github.com/pirapira/stateless-pancaketh"
    blurb? := some "Experimental Ethereum stateless guest implementation in Pancake."
    trackTags := [.evm]
  },
  {
    kind := .repo
    title := "formal-land/garden"
    url := "https://github.com/formal-land/garden"
    trackTags := [.zkVM]
  }
]

def grantsForTrack (track : TrackKey) : Array GrantAward :=
  grants.filter (·.relatedTrack == some track)

def resourcesForTrack (track : TrackKey) : Array ResourceItem :=
  resources.filter fun r => r.trackTags.any (· == track)

def resourceItemsByKind (kind : ResourceKind) : Array ResourceItem :=
  resources.filter (·.kind == kind)

end VerifiedZkEvmSite
