---
id: contract-2cbc8d10-signer-upgrade-only
format: 2
title: Vault upgrades stop if an upgrade signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Upgrades need two stored ECDSA signers; only an upgrade can replace them, so one migrating first
  ends upgrades.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  code: bytecode
  code_url: https://etherscan.io/address/0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa#code
  proxy_of: '0xe48cdb8c2e9a90cff77ce4814f0ef483b80f5e2c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the upgrade signers through a signed upgrade before either signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: execute-sel
  selector: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  fn: execute(address,bytes,bytes)
  says: the proxy has a signed execute function
  for:
  - action
  - evidence-1
  - upgradeable
  - what
- id: upgrade-sel
  selector: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  fn: upgradeTo(address)
  says: the proxy has an upgrade function
  for:
  - action
  - upgradeable
- id: self-only
  bytecode: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  has: 4f6e6c792063616c6c61626c652066726f6d2077697468696e20636f6e747261
  says: the upgrade functions revert with 'Only callable from within contract' unless the proxy calls itself
  for:
  - action
  - evidence-1
  - upgradeable
  - what
- id: ecrecover
  bytecode: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  has: 600060018d86868660405160008152602001604052604051610c569493929190611b04565b6020604051602081039080840390855afa15
  says: execute recovers each signature with a STATICCALL to the ecrecover precompile (address 1) forwarding all
    gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  has: 1626ba7e
  absent: true
  says: the proxy never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: threshold
  storage: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  slot: '0x1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c588'
  is: 2
  says: the upgrade signature threshold is 2
  for:
  - justification
  - upgradeable
  - what
- id: signer-1
  storage: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  slot: '0x8f1a78e5dd8a70d4cc57e365ff42182f03f2d1434a4b06c8c00f81d237773da3'
  is: 1
  says: 0x00554cccb9737e644e2f487548de72c6f8e25e09 is marked as an upgrade signer
  for:
  - justification
  - what
- id: signer-2
  storage: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  slot: '0xb6c1c7a87d79bd721528c13310f321210105136879f59684e0189d81e6d77b48'
  is: 1
  says: 0x618bccf83ae79039692af47733d3cd5f48f6850a is marked as an upgrade signer
  for:
  - justification
  - what
- id: signer-1-code
  code: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  is: empty
  says: the first signer has no code
  for:
  - what
- id: signer-2-code
  code: '0x618bccf83ae79039692af47733d3cd5f48f6850a'
  is: empty
  says: the second signer has no code
  for:
  - what
- id: signer-slot-proxy
  bytecode: '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  has: 7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  says: the proxy keys its signer list under this constant
  for:
  - action
- id: signer-slot-impl
  bytecode: '0xe48cdb8c2e9a90cff77ce4814f0ef483b80f5e2c'
  has: 7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  absent: true
  says: the vault code never touches the proxy's signer list
  for:
  - action
  - evidence-2
  - what
- id: impl-no-upgrade
  selector: '0xe48cdb8c2e9a90cff77ce4814f0ef483b80f5e2c'
  fn: upgradeTo(address)
  absent: true
  says: the vault code has no upgrade function
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa'
  is: 0
  says: the proxy holds no ETH
  for:
  - what
- id: deploy
  tx: '0x779112ea3554f2969b4f65d23c9049b8ba8c9fcaa42aaf90d0548b880c17c812'
  ok: true
  says: the deployment transaction, whose input names the proxy's signer list
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-2cbc8d10, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2/what-3/title/justification: ''exactly two signers'' is not shown; the signer list
    is a constructor-written mapping with no count, so the card should cite the creation transaction''s signer list
    or say ''at least these two'' (the card was edited after this answer)'
- who: reader-18, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified multisig vault proxy that runs implementation 0xe48cdb8c: it changes its code only
    through a self-call signed by two stored signers (threshold 2), recovered with ECDSA, with no ERC-1271 path
    and no unsigned upgrade; only an upgrade can replace the signers. Re-rated to INFORMATIONAL (PQ-17, migration
    notice): if either signer''s account takes real code, upgrades stop for good. It holds no ETH. The refuter objected
    that the card''s ''two signers'' had no on-chain count. I read the deployment input (tx 0x779112ea, XATU''s
    traces): the signer array has length 2, exactly 0x00554ccc and 0x618bccf8, so I added a tx check and that fact
    to the mechanism. The refuter''s answer is kept as refute-before-edit.json. A separate issue, the vault''s own
    owner list for withdrawals, holds the same keys and could get its own row.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. Upgrades need two stored ECDSA signers (threshold 2, exactly two set at deployment per the tx and mechanism), with no ERC-1271 or unsigned path and only an upgrade to replace them; the signers have no code, so it is a migration notice (INFORMATIONAL, PQ-17)."
  claims: "2a8600b98908cf5f8fab728239582b691956ecfdf42f6571b078e72e298fe674"
related: []
---

## What happens

This vault proxy changes its code only through a call signed by two stored signer keys, recovered with ECDSA. Both keys are plain accounts today. If either key's account takes real code, upgrades stop for good; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- The [proxy's code](https://etherscan.io/address/0x2cbc8d100cc2901e871f6b4d66a4448e4480a8fa#code) recovers each upgrade signature with ECDSA and accepts upgrades only from its own signed call.
- The [vault code](https://etherscan.io/address/0xe48cdb8c2e9a90cff77ce4814f0ef483b80f5e2c#code) it runs has no upgrade function and never writes the upgrade signer list.

## Reviewer notes

### Mechanism

Read from bytecode (unverified; decompiler output used only as a lead). execute(address,bytes,bytes) on the proxy requires the target to be the proxy itself, no ETH and calldata of at least 4 bytes, hashes the call with a nonce, and checks the signatures: their count must reach the threshold stored at keccak-slot 0x1f71...589 minus 1 (value 2), each is recovered by a STATICCALL to precompile 1 with all remaining gas, recovered addresses must be ascending and non-zero, and each must be marked in the signer mapping keyed under slot 0x7205...51e minus 1. Then the proxy calls itself with the data. upgradeTo and upgradeToAndCall require msg.sender to be the proxy, so upgrades go only through execute. upgradeToAndCall calls the proxy with data after switching the implementation, which reaches the new code by delegatecall and can rewrite the signer slots. The proxy runtime writes only the implementation slot and the nonce, so no function changes the signer list or threshold. The constructor (deployment transaction 0x779112ea...c812, block 24,700,830, sent by 0x00554c...5e09) installed signers 0x00554cccb9737e644e2f487548de72c6f8e25e09 and 0x618bccf83ae79039692af47733d3cd5f48f6850a with threshold 2, and initialized the vault with the same two owners. Deployment tx 0x779112ea sets exactly two signers (0x00554ccc, 0x618bccf8); nothing later writes the mapping.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the proxy has one STATICCALL (the recovery) and neither 0x1626ba7e nor 0x20c13b0b in its code.
- Ruled out: a fixed gas amount: the recovery STATICCALL is preceded by GAS, so it forwards all remaining gas.
- Ruled out: the vault resetting the upgrade signers: the implementation contains neither the signer-slot constant nor the EIP-1967 slot, and has no upgradeTo selector; its three CALLs are ETH sends with empty data and an ERC-20 transfer.
- Ruled out: an unused implementation: this address is the proxy, initialized (slot 8 is 1), with its EIP-1967 slot pointing at 0xe48cdb8c.
- Ruled out: the vault's own withdrawal and owner-management signatures use a separate owner list in the implementation's storage; that is another issue on this contract and is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
