---
id: contract-f9e8568a-notary-quorum
format: 2
title: Two forged notary keys empty a bridge escrow that nobody can upgrade
status: confirmed
severity: CRITICAL
justification: "Two forged notary keys send every deposit anywhere, and nobody can change the contract to a safer check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-27
block: 26724300
contract:
  address: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy an escrow whose notaries sign with a post-quantum scheme, and have it hold no more than one transfer until then."
evidence_level: executed
checks:
- id: notaries
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: notaries()(address[])
  is: ["0x2675404a935724b834a00c16697e53d232f7fcc7", "0x53fb2fc328f7437a546349b21e1d5ccdd811c241", "0xaee664e1e2262ca66bdc27d43977518394e490a5"]
  says: "the three notaries"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: threshold()(uint8)
  is: 2
  says: "two of them are enough"
  for: [what, evidence-1, justification, notes]
- id: no-owner
  selector: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: "owner()"
  absent: true
  says: "the contract has no owner"
  for: [what, justification, evidence-3, notes]
- id: usdc
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: token()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the escrow holds USDC"
  for: [what, notes]
- id: cap
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: escrowCap()(uint256)
  is: 50000000
  says: "it takes deposits up to 50 USDC in all"
  for: [notes]
- id: forged
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  data: "0xd75f1cee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000410af4a968de015ca089de3fed9e8c483a13060c93d5a4710e1c6e7e790683d4260cec6c00cf4dd3cb072989fde9401f04e0697ddd8887a0298d46b5ae0d427b6d1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f1a4fa2a85b9e3054d6d469cf6165fe39967e4170b4e693211066f26a04674963aa7813a123183d0bd977df16e88b08ad45bbcdbe803c63b6c14952debdbdd681c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000005d1cc64d6cf8450ca884fd303374857ca791b33e"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000a5658fb36b62277a378f8de87d6506ec54b4984d"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x684dbe925eb5d1bfbe4e9dedf349c56cfe86e34a900bb59015ab6e0f77fe2b92": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  is: "0x"
  says: "with test keys as two of the notaries and 20 USDC in the escrow, their signatures alone send all of it to an address they choose"
  for: [what, evidence-2, justification, notes]
- id: forged-refused
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  data: "0xd75f1cee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000410af4a968de015ca089de3fed9e8c483a13060c93d5a4710e1c6e7e790683d4260cec6c00cf4dd3cb072989fde9401f04e0697ddd8887a0298d46b5ae0d427b6d1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f1a4fa2a85b9e3054d6d469cf6165fe39967e4170b4e693211066f26a04674963aa7813a123183d0bd977df16e88b08ad45bbcdbe803c63b6c14952debdbdd681c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x684dbe925eb5d1bfbe4e9dedf349c56cfe86e34a900bb59015ab6e0f77fe2b92": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  reverts_with: "0x71036c35"
  says: "the same signatures are refused while the real notaries are stored"
  for: [what, evidence-2, notes]
- id: rotate
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  data: "0x626c83d500000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000416be9bb053c81c234f8a2e12f77530772f3a9823fd944b8f997d9129a11c234d72072df2f1207bff65cc043e87b6d1cc49fa5ae4d7b0e71d2303c2132ae2e0fb41b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004191aaa235b1191db402f5cb00d4db11d172958a6303fbb4b608ba24068cc0de1b6161cff09e4a3c09b9ebd276e7d9ce7f7d6535f19ce7bf8b3cc59e2a914deb431c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000005d1cc64d6cf8450ca884fd303374857ca791b33e"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000a5658fb36b62277a378f8de87d6506ec54b4984d"
  is: "0x"
  says: "with test keys as two of the notaries, the notaries they name are installed: more addresses, the same check"
  for: [what, justification, evidence-3, action, notes]
- id: rotate-refused
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  data: "0x626c83d500000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000416be9bb053c81c234f8a2e12f77530772f3a9823fd944b8f997d9129a11c234d72072df2f1207bff65cc043e87b6d1cc49fa5ae4d7b0e71d2303c2132ae2e0fb41b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004191aaa235b1191db402f5cb00d4db11d172958a6303fbb4b608ba24068cc0de1b6161cff09e4a3c09b9ebd276e7d9ce7f7d6535f19ce7bf8b3cc59e2a914deb431c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x71036c35"
  says: "the same change is refused while the real notaries are stored"
  for: [justification, evidence-3, notes]
- id: rotated
  tx: "0xfaef4bfc4f74a446a9f8b7f6e8c5cad237ebfe079a1bf8ac33e3ec3228105220"
  to: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  ok: true
  says: "the notaries were replaced by a call to rotate at block 26,723,579"
  for: [what, evidence-3, notes]
- id: notaries-before
  call: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: notaries()(address[])
  at: 26723578
  is: ["0x508bdacd672eee77dd31c33c2ee9f8cfbff8d4ec", "0x51a0a98bf17f551e95bf8112960d777afbbf631d", "0x64effac535ea9bccffc15f3df6a6491150731c78"]
  says: "one block earlier three other notaries were stored"
  for: [notes]
- id: empty-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"]
  is: 0
  says: "the escrow holds no USDC at the block"
  for: [notes]
- id: empty-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"]
  is: 0
  says: "the escrow holds no ETH at the block"
  for: [notes]
- id: no-impl-slot
  storage: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the EIP-1967 implementation slot is empty: this is not an upgradeable proxy"
  for: [what, upgradeable, notes]
- id: no-upgrade
  selector: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for: [what, upgradeable, notes]
- id: no-upgrade-call
  selector: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for: [what, upgradeable, notes]
- id: refund
  selector: "0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78"
  fn: "refund(uint64,bytes32,bytes32,uint64,bytes,bytes[])"
  says: "the code has the refund function of the verified BridgeEscrow"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2bc74-4995-72fa-b9a0-62f0934e9237, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two of three ECDSA notaries send all USDC to any address in the forged run; no owner or upgrade, only the notaries rotate, and the escrow holds no USDC or ETH."
  claims: "9d611193aeb9f85e5fcf5bb1fe3e1b508a892dbe34c44bc742ee8c34d5239796"
related:
- contract-f9e8568a-rotate-signer-before-migrating
- contract-a1b3bd40-notary-quorum
---

## What happens

This escrow holds users' USDC while it crosses a bridge. Two of three notary keys can send all of it to any address. Someone with a quantum computer who recovers two of those keys takes every deposit. It has no owner and no upgrade, and only the notaries can replace a notary, with another ECDSA key.

## Evidence

- [Two of the three notaries](https://etherscan.io/address/0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78) must sign, and that is enough.
- [Its code](https://etherscan.io/address/0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78#code) sends any amount to any address on those signatures, whoever submits them.
- [Its only way to change the notaries](https://etherscan.io/address/0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78#code) takes the same signatures and installs more addresses; there is no owner.

## Reviewer notes

### Mechanism

Unverified code, 10,587 bytes: a later version of the verified BridgeEscrow at 0xd29d3843304f1dd43ca686ef4f6100e03bb6b186, whose entry (bridgeescrow-d29d3843-notary-quorum) cites the source lines. withdraw takes a destination, an amount and the notaries' signatures and can be sent by anyone. rotate stores new addresses that must again sign with ECDSA. A refund needs the notaries too, so users can't leave without them.

### Checks

- eth_getCode at block 26,724,300: 10,587 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,724,300: no answer
- Sourcify and Etherscan for 0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78: not verified
- value at block 26,724,300: 0.00 ETH + 0 priced tokens = $0
- Header facts are those the scaffold read for contract-f9e8568a-rotate-signer-before-migrating at the same block.
- withdraw and rotate were each run twice at the block: signed by two test keys stored as notaries, accepted; with the real notaries stored, refused (SignerNotNotary).
- The escrow holds no USDC and no ETH at the block; an address that holds nothing is filed like any other.
- The notaries replaced themselves once, at block 26,723,579 (tx 0xfaef4bfc4f74a446a9f8b7f6e8c5cad237ebfe079a1bf8ac33e3ec3228105220), by rotate; one block earlier three other notaries were stored. Only the notaries' signatures change the set.

### History

- 2026-12-27: filed for #5881, beside contract-f9e8568a-rotate-signer-before-migrating.
- 2026-12-28: confirmed at CRITICAL for #5911 by a reader outside Claude and GLM; the empty balances, the one rotation at block 26,723,579 and the lack of an upgrade were checked.
