---
id: dvn-7af94ccd-dvn-signer-key
format: 2
title: "LayerZero message verifier rests on one key an attacker could forge"
status: confirmed
severity: MEDIUM
justification: 'The key forges one of two approvals a USDX adapter needs; its owner can switch only once a post-quantum verifier exists.'
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7af94ccd2897aae582a16a321745fdd0f1722b99"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7af94ccd2897aae582a16a321745fdd0f1722b99#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Replace this verifier by one that checks a post-quantum signature, and have the applications that list it switch."
evidence_level: executed
checks:
- id: "recover"
  source: "0x7af94ccd2897aae582a16a321745fdd0f1722b99"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "each signature is recovered with ECDSA.tryRecover, which calls ecrecover"
  for: [what, evidence-1, justification, notes, action]
- id: "admin-by-signature"
  source: "0x7af94ccd2897aae582a16a321745fdd0f1722b99"
  file: "contracts/uln/dvn/DVN.sol"
  line: 137
  has: "function quorumChangeAdmin(ExecuteParam calldata _param) external {"
  says: "anyone may submit the signed call that names a new administrator"
  for: [evidence-1, notes]
- id: "execute"
  source: "0x7af94ccd2897aae582a16a321745fdd0f1722b99"
  file: "contracts/uln/dvn/DVN.sol"
  line: 176
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: "an administrator submits the signed approvals"
  for: [evidence-1, notes]
- id: "quorum"
  call: "0x7af94ccd2897aae582a16a321745fdd0f1722b99"
  fn: "quorum()(uint64)"
  is: 1
  says: "one signature is enough"
  for: [what, evidence-1, justification, notes]
- id: "size"
  call: "0x7af94ccd2897aae582a16a321745fdd0f1722b99"
  fn: "signerSize()(uint64)"
  is: 1
  says: "the signer list has 1 address"
  for: [what, notes]
- id: "signers"
  call: "0x7af94ccd2897aae582a16a321745fdd0f1722b99"
  fn: "getSigners()(address[])"
  is: ["0x459b7d61b539ce967280e3f74ae057504ceced34"]
  says: "the current signers"
  for: [notes]
- id: "forge"
  call: "0x7af94ccd2897aae582a16a321745fdd0f1722b99"
  data: "0xf3b4ebd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000650000000000000000000000007af94ccd2897aae582a16a321745fdd0f1722b9900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004194365fa05acf47781f5178cca8e501f57de31c78967798cd07cd8f90b810812a5da9a6aaa96a4af97ee27e1dec94c874ca7066f81b834b32db551f3534ad15691b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x7af94ccd2897aae582a16a321745fdd0f1722b99": {"stateDiff": {"0x303866c57e9aadae03db9815978b6b026d4b836aeff73fdcd88da210c5b735fc": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "with a test key on the signer list, any account that holds the signature becomes administrator"
  for: [what, evidence-1, justification, notes]
- id: "forge-refused"
  call: "0x7af94ccd2897aae582a16a321745fdd0f1722b99"
  data: "0xf3b4ebd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000650000000000000000000000007af94ccd2897aae582a16a321745fdd0f1722b9900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004194365fa05acf47781f5178cca8e501f57de31c78967798cd07cd8f90b810812a5da9a6aaa96a4af97ee27e1dec94c874ca7066f81b834b32db551f3534ad15691b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x15ecadee"
  says: "without that change of the signer list the same call is refused"
  for: [what, evidence-1, justification, notes]
- id: "config-b2bb"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000b2bb90c4a498231fd7778c437f21904251765cdf00000000000000000000000000000000000000000000000000000000000075ad"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000007af94ccd2897aae582a16a321745fdd0f1722b990000000000000000000000000000000000000000000000000000000000000000"
  says: "the USDX adapter, endpoint 30125: 2 verifiers required, 0 of 0 optional ones; this one is required"
  for: [what, justification, notes, whose, evidence-2]
- id: "lib-b2bb"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xb2bb90c4a498231fd7778c437f21904251765cdf", 30125]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "messages from that endpoint come through the library that holds this configuration"
  for: [notes, evidence-2]
- id: "delegate-b2bb"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xb2bb90c4a498231fd7778c437f21904251765cdf"]
  is: "0xefcc67e01cac823907e78d0b1e8d755d60dfff34"
  says: "the account that can change the settings of the USDX adapter"
  for: [justification, action, notes, evidence-3]
- id: "drop-b2bb"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b2bb90c4a498231fd7778c437f21904251765cdf000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075ad00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xefcc67e01cac823907e78d0b1e8d755d60dfff34"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [justification, action, notes, evidence-3]
- id: "drop-other-b2bb"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b2bb90c4a498231fd7778c437f21904251765cdf000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075ad00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  says: "the same call from another account is refused"
  for: [justification, action, notes, evidence-3]
- id: "anchorage"
  call: "0x231a5c32e8792c327f4ecdc15aa3b6e82bc7f105"
  fn: "signers(address)(bool)"
  args: ["0x459b7d61b539ce967280e3f74ae057504ceced34"]
  is: true
  says: "the same key signs for Anchorage's verifier"
  for: [notes]
- id: "token-b2bb"
  call: "0xb2bb90c4a498231fd7778c437f21904251765cdf"
  fn: "token()(address)"
  is: "0x7671e2d04388b4fe92d0800666494cce53c12f32"
  says: "the adapter releases USDX"
  for: [what, notes]
- id: "held-b2bb"
  call: "0x7671e2d04388b4fe92d0800666494cce53c12f32"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb2bb90c4a498231fd7778c437f21904251765cdf"]
  is: 0
  says: "the adapter holds no USDX"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ac94-7bcf-754a-9072-ea4a5ab734dd, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quorum 1; the USDX adapter requires it with LayerZero Labs, holds no USDX, and answers to 0xefcc67e0"
  claims: "654fd9f294bb36aa41aec68393d731d20881f2508ae2c06341c4d978299d99b0"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: adapter owner's setter drops this verifier (drop passes, other refused) but only to another ECDSA verifier; adapter holds 0 USDX now, rated by design"
  claims: "29a02031322dace5b47b7260f355a0e61bb3a6177ffc24203f1d0ced74037d57"
related: []
---

## What happens

This LayerZero verifier approves cross-chain messages on one ECDSA signature. A quantum attacker who derives the key can approve fake ones. One USDX adapter requires it for messages from Celo. Forged with LayerZero Labs, a fake message would release what the adapter holds: nothing today.

## Evidence

- The [verifier](https://etherscan.io/address/0x7af94ccd2897aae582a16a321745fdd0f1722b99#code) accepts one signature, checked with ecrecover, to approve messages or to name a new administrator.
- [The USDX adapter](https://etherscan.io/address/0xb2bb90c4a498231fd7778c437f21904251765cdf) accepts a message from Celo once this verifier and LayerZero Labs approve it.
- [The adapter's owner](https://etherscan.io/address/0xefcc67e01cac823907e78d0b1e8d755d60dfff34) can drop this verifier by a setter call.

## Reviewer notes

### Mechanism

DVN.execute (ADMIN_ROLE, DVN.sol line 176) checks MultiSig.verifySignatures: exactly quorum x 65 bytes (line 94), each slice recovered with ECDSA.tryRecover (line 104), signers ascending and on the stored list. It then makes the signed call, in practice ReceiveUln302.verify. quorumChangeAdmin (line 137) is open to anyone who holds the signatures and names a new administrator, so the signer keys are enough for both. setSigner is onlySelf and takes an address, so new signers are ECDSA keys too.

The signer 0x459b7d61 also signs for Anchorage's verifier (0x231a5c32), which guards the USAT adapter: the same recovered key opens both. The adapter releases the USDX it holds, and it holds none at the block.

Rated MEDIUM (exposure rubric, step 3): one account can drop this verifier from every application that needs it by a setter call. The other verifiers it can name today check ECDSA too, so one that checks a post-quantum signature has to be built first.

### Checks

- eth_getCode at block 26,700,000: 20,004 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x7af94ccd2897aae582a16a321745fdd0f1722b99: verified, name DVN
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Applications: the latest UlnConfigSet event per application and chain in LayerZero's two receive libraries that names this verifier, then the settings re-read at the block.
- setConfig was simulated without this verifier, from the controller and from another account.
- value.usd is 0: tools/tokens.json has no price for USDX.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for issue #5279.
- 2026-12-25: confirmed for issue #5302.
- 2026-12-26: LOW to MEDIUM: no post-quantum verifier exists yet to switch to (the owner on LayerZero, 2026-12-26, #209).
