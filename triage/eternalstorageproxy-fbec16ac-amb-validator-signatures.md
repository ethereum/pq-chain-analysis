---
id: eternalstorageproxy-fbec16ac-amb-validator-signatures
format: 2
title: "Elastos token vault releases its USDC on two forgeable validator signatures"
status: candidate
severity: MEDIUM
justification: "Two forged keys release the held tokens; a 4-signature wallet can upgrade the vault."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  name: "EternalStorageProxy"
  project:
  label:
  code: "bytecode"
  code_url: "https://etherscan.io/address/0xe7afc97ae3b82c3eebb4bd5f96dd5fa84299490c#code"
  proxy_of: "0xe7afc97ae3b82c3eebb4bd5f96dd5fa84299490c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
value:
  usd: 108505
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to require a post-quantum attestation beside the bridge's message before it pays."
evidence_level: executed
checks:
- id: "impl"
  call: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  fn: "implementation()(address)"
  is: "0xe7afc97ae3b82c3eebb4bd5f96dd5fa84299490c"
  says: "the proxy reports this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "upowner"
  call: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  fn: "upgradeabilityOwner()(address)"
  is: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
  says: "the upgradeability owner is a multi-signature wallet"
  for:
  - admin
  - upgradeable
  - action
  - justification
- id: "upthr"
  call: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
  fn: "required()(uint256)"
  is: 4
  says: "that wallet needs 4 of its owners"
  for:
  - justification
  - action
- id: "upgrade"
  source: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  file: "EternalStorageProxy.sol"
  lines: [303, 303]
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "only the upgradeability owner can replace the code"
  for:
  - upgradeable
  - action
  - justification
- id: "ecdsa"
  source: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  file: "ForeignAMB.sol"
  lines: [156, 157]
  has: "address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));"
  says: "each signature is recovered with ecrecover and must come from a listed validator"
  for:
  - what
  - evidence-2
  - justification
- id: "gate"
  source: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  file: "ForeignAMB.sol"
  line: 1387
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message runs only after the validator signature check"
  for:
  - what
  - evidence-2
  - justification
- id: "required"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "requiredSignatures()(uint256)"
  is: 2
  says: "two validator signatures are enough"
  for:
  - what
  - evidence-2
  - justification
- id: "bridge-fbec"
  call: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  fn: "bridgeContract()(address)"
  is: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  says: "this mediator obeys this message bridge"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
- id: "pays"
  call: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  data: "0x125e4cfb000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007777777777777777777777777777777777777777000000000000000000000000000000000000000000000000000000194357a600"
  from: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  override: {"0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8": {"code": "0x7f000000000000000000000000e6fd75ff38adca4b97fbcd938c86b987724318675f5260205ff3"}}
  is: "0x"
  says: "with the bridge stubbed to report the Elastos-side vault as sender, its call sends 108,504 USDC to any named address"
  for:
  - what
  - evidence-1
  - justification
- id: "wrong-sender"
  call: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  data: "0x125e4cfb000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007777777777777777777777777777777777777777000000000000000000000000000000000000000000000000000000194357a600"
  from: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  override: {"0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8": {"code": "0x7f00000000000000000000000011111111111111111111111111111111111111115f5260205ff3"}}
  reverts: true
  says: "the same call reverts when the bridge reports another sender"
  for:
  - what
  - evidence-1
- id: "wrong-caller"
  call: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  data: "0x125e4cfb000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007777777777777777777777777777777777777777000000000000000000000000000000000000000000000000000000194357a600"
  from: "0x2222222222222222222222222222222222222222"
  override: {"0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8": {"code": "0x7f000000000000000000000000e6fd75ff38adca4b97fbcd938c86b987724318675f5260205ff3"}}
  reverts: true
  says: "the same call reverts from any other caller"
  for:
  - what
  - evidence-1
- id: "other"
  call: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  fn: "mediatorContractOnOtherSide()(address)"
  is: "0xe6fd75ff38adca4b97fbcd938c86b98772431867"
  says: "the Elastos-side vault a message must name"
  for:
  - what
  - notes
- id: "bal-a0b8"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfbec16ac396431162789ff4b5f65f47978988d7f"]
  is: 108504519353
  says: "it holds this USDC"
  for:
  - what
  - evidence-3
  - whose
- id: "bal-13c9"
  call: "0x13c99770694f07279607a6274f28a28c33086424"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfbec16ac396431162789ff4b5f65f47978988d7f"]
  is: 9601307468264218478125588
  says: "it holds 9.6 million MTRL"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault holds the USDC, MTRL and other tokens users bridged to the Elastos chain. It pays them out when the Elastos message bridge says so, and that bridge believes two validators' ECDSA signatures. A quantum attacker who derives both keys can take the tokens.

## Evidence

- Run at the block, [the vault](https://etherscan.io/address/0xfbec16ac396431162789ff4b5f65f47978988d7f#code) sends its USDC to any address its bridge names for the Elastos-side vault, and refuses any other caller or sender.
- Its bridge is the [Elastos message bridge](https://etherscan.io/address/0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8), which runs a message once two of its two validators' ECDSA signatures check out.
- It holds 108,505 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xfbec16ac396431162789ff4b5f65f47978988d7f) and 9.6 million MTRL.

## Reviewer notes

### Mechanism

The proxy runs unverified code 0xe7afc97a since block 14,849,841 (explorers still show the older verified implementation 0xa1ecfc2b). handleBridgedTokens(token, recipient, value) was executed at the block: it needs the bridge 0x4fa2ebf8 as caller and its messageSender() to be the Elastos-side mediator, then transfers. The bridge itself runs any message its validators signed. Rated MEDIUM (exposure rubric, step 3): the code can be replaced only by multi-signature wallets, and a post-quantum check needs an upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x545af626985dc4f791cc38e477940daa18b531d5
- Sourcify for 0xfbec16ac396431162789ff4b5f65f47978988d7f: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 4 priced tokens = $108,505
- Ruled out: a limit that protects the balance: the executed call takes the whole USDC balance at once.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
