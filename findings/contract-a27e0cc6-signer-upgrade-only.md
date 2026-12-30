---
id: contract-a27e0cc6-signer-upgrade-only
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
  address: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa27e0cc6928c91e0e09a4f358cc4281f4129f225#code
  proxy_of: "0x283890327b4c6080404b1174cbf8436bd446888c"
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
  call: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  fn: signerList()(address[])
  is: ["0x763c0f7a67fba80b17483cf5468ebc5b3aa7e391", "0x462fcb4d1c779af479fa1c909a87227c3b96b34e", "0xbed1ae973f7b20be01f5b23eacb29f8a4f0e4bde"]
  says: "the vault's three signers"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  fn: threshold()(uint256)
  is: 2
  says: "two of them must sign"
  for: [what, evidence-1, justification, notes]
- id: pay-1
  bytecode: "0x283890327b4c6080404b1174cbf8436bd446888c"
  has: "63aa1f8530"
  says: "the function that pays out on signatures is in the code"
  for: [what, evidence-2, notes]
- id: pay-2
  bytecode: "0x283890327b4c6080404b1174cbf8436bd446888c"
  has: "6307a1d61d"
  says: "and so is the one that runs a call on signatures"
  for: [notes]
- id: deposit
  selector: "0x283890327b4c6080404b1174cbf8436bd446888c"
  fn: "deposit(bytes32,address,uint256)"
  says: "users pay in with deposit"
  for: [what, evidence-2, notes]
- id: no-1271
  selector: "0x283890327b4c6080404b1174cbf8436bd446888c"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code never asks a signer's account for an ERC-1271 answer"
  for: [what, evidence-2, notes]
- id: governance
  call: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  fn: governance()(address)
  is: "0x8191d4791696596fad0b59a666d94f0f7b2ddfa1"
  says: "the vault's governance"
  for: [evidence-3, notes]
- id: upgrade
  call: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  data: "0x4f1ef286000000000000000000000000283890327b4c6080404b1174cbf8436bd446888c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8191d4791696596fad0b59a666d94f0f7b2ddfa1"
  is: "0x"
  says: "governance can upgrade the vault by a direct call"
  for: [justification, evidence-3, action, notes]
- id: upgrade-other
  call: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  data: "0x4f1ef286000000000000000000000000283890327b4c6080404b1174cbf8436bd446888c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [evidence-3, notes]
- id: gov-safe
  call: "0x8191d4791696596fad0b59a666d94f0f7b2ddfa1"
  fn: getThreshold()(uint256)
  is: 1
  says: "governance is a Safe that can act"
  for: [justification, notes]
- id: signer-1
  code: "0x763c0f7a67fba80b17483cf5468ebc5b3aa7e391"
  is: empty
  says: "this signer is a plain account today"
  for: [notes]
- id: signer-2
  code: "0x462fcb4d1c779af479fa1c909a87227c3b96b34e"
  is: empty
  says: "this signer is a plain account today"
  for: [notes]
- id: signer-3
  code: "0xbed1ae973f7b20be01f5b23eacb29f8a4f0e4bde"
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
  args: ["0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"]
  is: 0
  says: "the vault holds no USDC at the block"
  for: [what, notes]
- id: gov-safe-owners
  call: "0x8191d4791696596fad0b59a666d94f0f7b2ddfa1"
  fn: getOwners()(address[])
  is: ["0x8962a18d2f7f89ae2ca1222b132858d5bf345edb", "0x5d5074fe6ad5a6a45cf66217d718ce8cf9ce8fe6", "0x7afe134bad08e70f3143c5212955239ade95364d"]
  says: "that Safe has three owners, and any one of them is enough"
  for: [justification, action, evidence-3, notes]
- id: gov-owner-1
  code: "0x8962a18d2f7f89ae2ca1222b132858d5bf345edb"
  is: empty
  says: "this owner is a plain account with no code"
  for: [justification, action, notes]
- id: gov-owner-2
  code: "0x5d5074fe6ad5a6a45cf66217d718ce8cf9ce8fe6"
  is: empty
  says: "this owner is a plain account with no code"
  for: [justification, action, notes]
- id: gov-owner-3
  code: "0x7afe134bad08e70f3143c5212955239ade95364d"
  is: delegation
  says: "this owner is an account with an EIP-7702 delegation, which keeps its key"
  for: [justification, action, notes]
- id: list-short
  call: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  data: "0xf8b027cc00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041814a4a03ec601c7d3b1e17baa7b82598a26ed7e74165d5fd9befce0427bde63b745378c45755011cadb346ecd430fb38ff6de3ce52ddbeb6eef0f56acc22a68b1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041056d26d6618564b9fea643eef216832102ea30c09f2d8f17d3f2b65b4e6db23e0534173eef96332217e4655d40abf4bd1b0f1e385786c3b4ae4e458c198bb25e1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x0000000000000000000000001450ca5d8138d3ca7b4263dc3cb60ee02c2e0c45"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x00000000000000000000000017ec9d48e672a72f7b416682a6673ddae7374064"
  is: "0x"
  says: "with test keys as two of the signers, a listing of WETH they signed is accepted from a stranger"
  for: [what, evidence-2, justification, notes]
- id: forged-short
  call: "0x7777777777777777777777777777777777777777"
  data: "0x07a1d61d3333333333333333333333333333333333333333333333333333333333333333000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000bababababababababababababababababababad10000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000418032b580a59d2e265f7a20206625c60d1c743abbd5da502b3a80f8da5c46f33a60d85e5ec72685f9833e3a669c96352c100ee9dc2db5a064502c3d412e66674b1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165cdd399bc8f119fc1761b94fa547275b39b79389aaa4d5dc235c6f1ad987b6f0c9a79f459a698c134e1790082370300421cf7ff68557831ccbb820f5545087d1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x0000000000000000000000001450ca5d8138d3ca7b4263dc3cb60ee02c2e0c45"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x00000000000000000000000017ec9d48e672a72f7b416682a6673ddae7374064"
        "0xa550ba85c46b24b567d2e17cd597f2283877afab43603f46d5de7858f1bdb731": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa550ba85c46b24b567d2e17cd597f2283877afab43603f46d5de7858f1bdb732": "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff"
        "0xa550ba85c46b24b567d2e17cd597f2283877afab43603f46d5de7858f1bdb733": "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff"
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000000000000000000000000000000000000000000002"
        "0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19c": "0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000010000000000000000"
    "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2":
      stateDiff:
        "0x15221a0868f097a3b80cf8d8f331ed50b4c0e924c0d82b27c32e668b2f7cda38": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
    "0x7777777777777777777777777777777777777777":
      code: "0x365f5f375f5f365f5f73a27e0cc6928c91e0e09a4f358cc4281f4129f2255af1156068576370a0823160e01b5f5273bababababababababababababababababababad160045260205f60245f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25afa5060205ff35b5f5ffd"
  is: "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  says: "once WETH is listed, a payment two test keys signed sends the vault's 1 WETH to a stranger"
  for: [what, evidence-2, justification, notes]
- id: forged-short-refused
  call: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  data: "0x07a1d61d3333333333333333333333333333333333333333333333333333333333333333000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000bababababababababababababababababababad10000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000418032b580a59d2e265f7a20206625c60d1c743abbd5da502b3a80f8da5c46f33a60d85e5ec72685f9833e3a669c96352c100ee9dc2db5a064502c3d412e66674b1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165cdd399bc8f119fc1761b94fa547275b39b79389aaa4d5dc235c6f1ad987b6f0c9a79f459a698c134e1790082370300421cf7ff68557831ccbb820f5545087d1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225":
      stateDiff:
        "0xa550ba85c46b24b567d2e17cd597f2283877afab43603f46d5de7858f1bdb731": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa550ba85c46b24b567d2e17cd597f2283877afab43603f46d5de7858f1bdb732": "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff"
        "0xa550ba85c46b24b567d2e17cd597f2283877afab43603f46d5de7858f1bdb733": "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff"
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000000000000000000000000000000000000000000002"
        "0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19c": "0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000010000000000000000"
  reverts_with: "0x66cadbb4"
  says: "with its real signers, the vault refuses the same payment"
  for: [what, evidence-2, justification, notes]
- id: limits
  call: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  fn: "limits(address)(bool,uint256,uint256)"
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: [false, 0, 0]
  says: "WETH is not listed at the block, so the listing comes first"
  for: [what, evidence-2, justification, notes]
- id: safe-acts
  call: "0x8191d4791696596fad0b59a666d94f0f7b2ddfa1"
  data: "0x6a761202000000000000000000000000a27e0cc6928c91e0e09a4f358cc4281f4129f2250000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000644f1ef286000000000000000000000000283890327b4c6080404b1174cbf8436bd446888c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410000000000000000000000008962a18d2f7f89ae2ca1222b132858d5bf345edb00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000"
  from: "0x8962a18d2f7f89ae2ca1222b132858d5bf345edb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "one owner alone can have the Safe upgrade the vault, through execTransaction"
  for: [justification, action, evidence-3, notes]
- id: safe-guard
  storage: "0x8191d4791696596fad0b59a666d94f0f7b2ddfa1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0"
  says: "no guard limits what the Safe can do"
  for: [justification, notes]
- id: listed
  storage: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  slot: "0x4"
  is: "0x1"
  says: "the list of tokens the vault takes has one entry"
  for: [what, notes]
- id: listed-usdc
  storage: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  slot: "0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19b"
  is: "0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "that entry is USDC"
  for: [what, notes]
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"]
  is: 0
  says: "the vault holds no ETH at the block"
  for: [what, notes]
- id: usdc-limits
  call: "0xa27e0cc6928c91e0e09a4f358cc4281f4129f225"
  fn: "limits(address)(bool,uint256,uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [true, 0, 0]
  says: "USDC is listed, with both payout limits at zero"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two of three fixed ECDSA signers and a live governance Safe whose one-owner upgrade passes are settled by signers, threshold, no-1271, gov-safe-owners and safe-acts."
  claims: "8e5edc01a001081fb26c80da335662d94e23f6ce6e0365dff171afbf93aeb754"
related: []
---

## What happens

This vault takes users' deposits and pays out only on two of its three signers' signatures, checked with ecrecover only. Once two of them take real code, payouts stop: users can't make a signer vouch, and only an upgrade by the vault's governance frees the money. It holds no ETH and no USDC.

## Evidence

- The vault names [three signers](https://etherscan.io/address/0xa27e0cc6928c91e0e09a4f358cc4281f4129f225#readProxyContract) and needs two of them.
- [Its code](https://etherscan.io/address/0x283890327b4c6080404b1174cbf8436bd446888c#code) recovers each signature with ecrecover and pays only a listed signer's order; it never asks an account with code.
- [Governance](https://etherscan.io/address/0x8191d4791696596fad0b59a666d94f0f7b2ddfa1) can upgrade the vault, but has no call that replaces a signer or pays a depositor.

## Reviewer notes

### Mechanism

A proxy (EIP-1967) of 0x283890327b4c6080404b1174cbf8436bd446888c, unverified, read from the bytecode. deposit(bytes32,address,uint256) takes a listed token. Six functions check signatures (0xaa1f8530 and 0x07a1d61d pay or call out; 0xf8b027cc, 0xe6bf0bf9, 0xcab80044 and 0x8ae9b676 change settings, the signers among them), and each looks every recovered address up in the stored set. Governance calls setPaused, setGuardian, setLimits, the calls that queue, apply or cancel a limit change, disallow, transferGovernance and upgradeToAndCall directly. sweep, open to anyone, moves only what exceeds the recorded deposits. So with the quorum gone the signers are replaced by an upgrade alone. Anyone may submit the signatures. Under the amended EIP-8151 a signer whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party.

### Checks

- EIP-1967 implementation slot at block 26,720,000: 0x283890327b4c6080404b1174cbf8436bd446888c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,720,000: no answer
- Sourcify and Etherscan for 0x283890327b4c6080404b1174cbf8436bd446888c: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- An abstract run of the whole runtime code, every branch: which functions reach ecrecover, what the recovered address is compared with, and which functions write state without a signature.
- Runs: a payment that two test keys signed, stored as two of the signers, leaves the vault; the same payment is refused while the real signers are stored. The run lists WETH first, because only USDC is listed at the block; USDC's payout limits are zero there (`usdc-limits`), so the signers have to set them before a USDC payout.
- HIGH, not CRITICAL: the governance is live and its upgrade call passes at the block. It is a Safe that any one of its three owners can act for.
- 0x0c654db9 sets the first signers and has already run, from the creation transaction.
- Upgradeable: yes. The implementation's upgradeToAndCall passes when governance calls it and reverts for anyone else (`upgrade`, `upgrade-other`).
- Holdings at the block: the list of tokens it takes holds one entry, USDC (`listed`, `listed-usdc`), and it holds no USDC and no ETH.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-28: filed for #5740, the same design as the vault skylenet named there. The question on the upgrade path is answered by the two upgrade checks (#6034).
- 2026-12-29: the governance Safe's owners were read and a signed payment was run (readers' objections, batches 21 and 23, #6034).
- 2026-12-29: its token list and its ETH were read (batch 30, #6034).
- 2026-12-29: the notes no longer say that no token is listed: USDC is (batch 32, #6034).
- 2026-12-29: a line that no token ever moved is dropped (batch 33, #6034).
- 2026-12-30: at block 26,739,200 the governance Safe has four owners, not three; one is still enough. The finding is unchanged (#6541).
