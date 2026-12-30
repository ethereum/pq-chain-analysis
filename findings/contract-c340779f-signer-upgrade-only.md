---
id: contract-c340779f-signer-upgrade-only
format: 2
title: A vault can't pay depositors once two of three signers' accounts have real code
status: confirmed
severity: HIGH
justification: "Depositors can't make a signer vouch; only an upgrade by the vault's live governance would free their funds."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0xc340779f373bc6fcb72f3c82fe275464a5beb742"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc340779f373bc6fcb72f3c82fe275464a5beb742#code
  proxy_of: "0xe547ca30e06f7a8c5ea45560dd949cfeeeb1bc71"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Have the signers sign in new keys, or upgrade, before a second signer's account takes real code."
evidence_level: bytecode
checks:
- id: signers
  call: "0xc340779f373bc6fcb72f3c82fe275464a5beb742"
  fn: signerList()(address[])
  is: ["0x2d9adbe827b8501dfb71e1b740f443cf38337b83", "0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f", "0x8972724215d38e6b8bd3b82b4737221f9945af34"]
  says: "the vault's three signers"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0xc340779f373bc6fcb72f3c82fe275464a5beb742"
  fn: threshold()(uint256)
  is: 2
  says: "two of them must sign"
  for: [what, evidence-1, justification, notes]
- id: pay-1
  bytecode: "0xe547ca30e06f7a8c5ea45560dd949cfeeeb1bc71"
  has: "63aa1f8530"
  says: "the function that pays out on signatures is in the code"
  for: [what, evidence-2, notes]
- id: pay-2
  bytecode: "0xe547ca30e06f7a8c5ea45560dd949cfeeeb1bc71"
  has: "6307a1d61d"
  says: "and so is the one that runs a call on signatures"
  for: [notes]
- id: deposit
  selector: "0xe547ca30e06f7a8c5ea45560dd949cfeeeb1bc71"
  fn: "deposit(bytes32,address,uint256)"
  says: "users pay in with deposit"
  for: [what, evidence-2, notes]
- id: no-1271
  selector: "0xe547ca30e06f7a8c5ea45560dd949cfeeeb1bc71"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code never asks a signer's account for an ERC-1271 answer"
  for: [what, evidence-2, notes]
- id: governance
  call: "0xc340779f373bc6fcb72f3c82fe275464a5beb742"
  fn: governance()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: "the vault's governance"
  for: [evidence-3, notes]
- id: upgrade
  call: "0xc340779f373bc6fcb72f3c82fe275464a5beb742"
  data: "0x4f1ef286000000000000000000000000e547ca30e06f7a8c5ea45560dd949cfeeeb1bc7100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  is: "0x"
  says: "governance can upgrade the vault by a direct call"
  for: [justification, evidence-3, action, notes]
- id: upgrade-other
  call: "0xc340779f373bc6fcb72f3c82fe275464a5beb742"
  data: "0x4f1ef286000000000000000000000000e547ca30e06f7a8c5ea45560dd949cfeeeb1bc7100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [evidence-3, notes]
- id: gov-live
  nonce: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  min: 192
  says: "governance is an account that has sent transactions"
  for: [justification, notes]
- id: signer-1
  code: "0x2d9adbe827b8501dfb71e1b740f443cf38337b83"
  is: empty
  says: "this signer is a plain account today"
  for: [notes]
- id: signer-2
  code: "0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f"
  is: empty
  says: "this signer is a plain account today"
  for: [notes]
- id: signer-3
  code: "0x8972724215d38e6b8bd3b82b4737221f9945af34"
  is: empty
  says: "this signer is a plain account today"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc340779f373bc6fcb72f3c82fe275464a5beb742"]
  is: 0
  says: "the vault holds no USDC at the block"
  for: [what, notes]
- id: gov-code
  code: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  is: "empty"
  says: "governance is a plain account with no code"
  for: [justification, evidence-3, notes]
- id: forged-short
  call: "0x7777777777777777777777777777777777777777"
  data: "0x07a1d61d3333333333333333333333333333333333333333333333333333333333333333000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bababababababababababababababababababad10000000000000000000000000000000000000000000000000000000001312d0000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ffbfad8db396a0d81dc2c4afb64ededa22f503b4b72a9fc0d0031b558957380829c2837fcb3b687a5e2e17db3f392c16ada486e26690c210e43f7e6bb28ebbd31b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a8e7d5e526e4a5fabed5c5c794c5818e803fc861ac934690d34c43d45e9c88a2472bbc83625e5503cdaa1a12ac8a39e6ec06b3b41578d2ba16e3dc9bd6e638f71c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc340779f373bc6fcb72f3c82fe275464a5beb742":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x0000000000000000000000001450ca5d8138d3ca7b4263dc3cb60ee02c2e0c45"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x00000000000000000000000017ec9d48e672a72f7b416682a6673ddae7374064"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xbe61234804844e4dd632e6130db1bf212798b1349f439c95445e43eb09e8ef36": "0x0000000000000000000000000000000000000000000000000000000001312d00"
    "0x7777777777777777777777777777777777777777":
      code: "0x365f5f375f5f365f5f73c340779f373bc6fcb72f3c82fe275464a5beb7425af1156068576370a0823160e01b5f5273bababababababababababababababababababad160045260205f60245f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485afa5060205ff35b5f5ffd"
  is: "0x0000000000000000000000000000000000000000000000000000000001312d00"
  says: "a payment two test keys signed sends the vault's 20 USDC to a stranger"
  for: [what, evidence-2, justification, notes]
- id: forged-short-refused
  call: "0xc340779f373bc6fcb72f3c82fe275464a5beb742"
  data: "0x07a1d61d3333333333333333333333333333333333333333333333333333333333333333000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bababababababababababababababababababad10000000000000000000000000000000000000000000000000000000001312d0000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ffbfad8db396a0d81dc2c4afb64ededa22f503b4b72a9fc0d0031b558957380829c2837fcb3b687a5e2e17db3f392c16ada486e26690c210e43f7e6bb28ebbd31b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a8e7d5e526e4a5fabed5c5c794c5818e803fc861ac934690d34c43d45e9c88a2472bbc83625e5503cdaa1a12ac8a39e6ec06b3b41578d2ba16e3dc9bd6e638f71c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x66cadbb4"
  says: "with its real signers, the vault refuses the same payment"
  for: [what, evidence-2, justification, notes]
- id: limits
  call: "0xc340779f373bc6fcb72f3c82fe275464a5beb742"
  fn: "limits(address)(bool,uint256,uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [true, "115792089237316195423570985008687907853269984665640564039457584007913129639935", "115792089237316195423570985008687907853269984665640564039457584007913129639935"]
  says: "USDC is listed, with both limits at the maximum"
  for: [what, evidence-2, justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2bf91-99cb-70cb-8be2-5f00e3de5956, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three signers/2-of-3, forged-short payment and refusal, no-1271, USDC 0 and live governance upgrade settle the vault lock."
  claims: "0bb72ce460cd8836f698d953ad888373ea2f222f285136941c43ff0fa2c23a51"
related: []
---

## What happens

This vault takes users' deposits and pays out only on two of its three signers' signatures, checked with ecrecover only. Once two of them take real code, payouts stop: users can't make a signer vouch, and only an upgrade by the vault's governance frees the money. It held no USDC at the block.

## Evidence

- The vault names [three signers](https://etherscan.io/address/0xc340779f373bc6fcb72f3c82fe275464a5beb742#readProxyContract) and needs two of them.
- [Its code](https://etherscan.io/address/0xe547ca30e06f7a8c5ea45560dd949cfeeeb1bc71#code) recovers each signature with ecrecover and pays only a listed signer's order; it never asks an account with code.
- [Governance](https://etherscan.io/address/0xc4e5bb484f97a99169732931fcc0b5ab503a798d) can upgrade the vault, but has no call that replaces a signer or pays a depositor.

## Reviewer notes

### Mechanism

A proxy (EIP-1967) of 0xe547ca30e06f7a8c5ea45560dd949cfeeeb1bc71, unverified, read from the bytecode. deposit(bytes32,address,uint256) takes a listed token. Six functions check signatures (0xaa1f8530 and 0x07a1d61d pay or call out; 0xf8b027cc, 0xe6bf0bf9, 0xcab80044 and 0x8ae9b676 change settings, the signers among them), and each looks every recovered address up in the stored set. Governance calls setPaused, setGuardian, setLimits, the calls that queue, apply or cancel a limit change, disallow, transferGovernance and upgradeToAndCall directly. sweep, open to anyone, moves only what exceeds the recorded deposits. So with the quorum gone the signers are replaced by an upgrade alone. Anyone may submit the signatures. Under the amended EIP-8151 a signer whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party.

### Checks

- eth_getCode at block 26,720,000: 130 bytes
- EIP-1967 implementation slot at block 26,720,000: 0xe547ca30e06f7a8c5ea45560dd949cfeeeb1bc71
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,720,000: no answer
- Sourcify for 0xc340779f373bc6fcb72f3c82fe275464a5beb742: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0xe547ca30e06f7a8c5ea45560dd949cfeeeb1bc71: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- An abstract run of the whole runtime code, every branch: which functions reach ecrecover, what the recovered address is compared with, and which functions write state without a signature. Between blocks 26,603,413 and 26,688,079 it logged 13 deposits and nine signed payments.
- Runs: a payment that two test keys signed, stored as two of the signers, leaves the vault; the same payment is refused while the real signers are stored.
- HIGH, not CRITICAL: the governance is live and its upgrade call passes at the block.
- 0x0c654db9 sets the first signers and has already run, from the creation transaction; which of the four settings functions changes them later is not established.
- Upgradeable: yes. The implementation's upgradeToAndCall passes when governance calls it and reverts for anyone else (`upgrade`, `upgrade-other`).
- Use: 28 USDC transfers up to the block, and as much went out as came in.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-28: filed for #5740, the same design as the vault skylenet named there. The question on the upgrade path is answered by the two upgrade checks (#6034).
- 2026-12-29: a signed payment was run (batch 23, #6034).
