---
id: bridgeescrow-d29d3843-notary-quorum
format: 2
title: Two forged notary keys empty a bridge escrow that nobody can upgrade
status: candidate
severity: CRITICAL
justification: "Two forged notary keys send every deposit anywhere, and nobody can change the contract to a safer check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  name: "BridgeEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd29d3843304f1dd43ca686ef4f6100e03bb6b186#code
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
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: notaries()(address[])
  is: ["0x0222a33fb8ddd39fe7b66f410199a97d130929dd", "0x462580c30e73535e239472f71e5d64a479c55f20", "0xc6f5e790e866587d0db878ad6b972519265ac5f4"]
  says: "the three notaries"
  for: [what, evidence-2, notes]
- id: threshold
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: threshold()(uint8)
  is: 2
  says: "two of them are enough"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: recover
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  line: 601
  has: "address signer = ECDSA.recover(dig, signatures[i]);"
  says: "each notary signature is recovered with ECDSA, with no other way"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: member
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  line: 603
  has: "if (!isNotary(signer)) revert SignerNotNotary();"
  says: "the recovered address must be a stored notary"
  for: [what, evidence-1, notes]
- id: refund
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  lines: [415, 419]
  has: "Action.REFUND, depositRef, d.amount, d.depositor, deadline"
  says: "a refund to the depositor needs the notaries too"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: withdraw
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  lines: [464, 477]
  has: "token.safeTransfer(destination, amount);"
  says: "withdraw sends any amount to any address on the notaries' signatures alone"
  for: [what, evidence-1, evidence-2, justification, notes, evidence-3]
- id: rotate
  source: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  file: src/BridgeEscrow.sol
  lines: [495, 510]
  has: "_requireQuorum(structHash, deadline, signatures);"
  says: "only the notaries' own signatures replace the notaries"
  for: [justification, evidence-3, action, notes]
- id: usdc
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: token()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the escrow holds USDC"
  for: [what, notes]
- id: notary-1
  code: "0x0222a33fb8ddd39fe7b66f410199a97d130929dd"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-2
  code: "0x462580c30e73535e239472f71e5d64a479c55f20"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-3
  code: "0xc6f5e790e866587d0db878ad6b972519265ac5f4"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: forged
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  data: "0xd75f1cee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000001312d000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a9a186440968eb469949b092cbef1c0fe5fcfd8d3520773c8d283f05b5fac201282a72effcf791ecba251a0954c7db9a9c710aa815b279f2633b2e14e47ac5fe1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ab3ee4d9015566dfe1f47fcbc315aa1442532299e69ab6a4feaaf5ffd1f78c1e6741b236ba9200bc679df966c3f8452dbeee3faee705494b16b47cd219d59cdc1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x00000000000000000000000033e3a6e5fec7c9a6dacecdb4b195cc99b1c61d5b"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x0000000000000000000000006b955046443a65d80c9c84018031526df80ca2cc"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x57e1ed4eefa9ca165252babbd8d1682ed5a5bedae30c8039e9d733648ef6b8dc": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  is: "0x"
  says: "with test keys as two of the notaries and 20 USDC in the escrow, their signatures alone send all of it to an address they choose"
  for: [what, evidence-3, justification, notes]
- id: forged-refused
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  data: "0xd75f1cee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000001312d000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a9a186440968eb469949b092cbef1c0fe5fcfd8d3520773c8d283f05b5fac201282a72effcf791ecba251a0954c7db9a9c710aa815b279f2633b2e14e47ac5fe1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ab3ee4d9015566dfe1f47fcbc315aa1442532299e69ab6a4feaaf5ffd1f78c1e6741b236ba9200bc679df966c3f8452dbeee3faee705494b16b47cd219d59cdc1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x57e1ed4eefa9ca165252babbd8d1682ed5a5bedae30c8039e9d733648ef6b8dc": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  reverts: true
  says: "the same signatures are refused while the real notaries are stored"
  for: [what, evidence-3, notes]
- id: deposited
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: "totalDeposited()(uint256)"
  is: 31964400
  says: "users have deposited 31.9644 USDC so far"
  for: [notes]
- id: withdrawn
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: "totalWithdrawn()(uint256)"
  is: 31964400
  says: "as much was withdrawn"
  for: [notes]
- id: cap
  call: "0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"
  fn: "escrowCap()(uint256)"
  is: 50000000
  says: "the escrow takes up to 50 USDC"
  for: [notes]
- id: held-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd29d3843304f1dd43ca686ef4f6100e03bb6b186"]
  is: 0
  says: "it holds no USDC at the block"
  for: [notes]
- id: notary-1-nonce
  nonce: "0x0222a33fb8ddd39fe7b66f410199a97d130929dd"
  is: 0
  says: "this notary has never sent a transaction"
  for: [notes]
- id: notary-2-nonce
  nonce: "0x462580c30e73535e239472f71e5d64a479c55f20"
  is: 0
  says: "this notary has never sent a transaction"
  for: [notes]
- id: notary-3-nonce
  nonce: "0xc6f5e790e866587d0db878ad6b972519265ac5f4"
  is: 0
  says: "this notary has never sent a transaction"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridgeescrow-d29d3843-rotate-signer-before-migrating
---

## What happens

This escrow holds users' USDC while it crosses a bridge. Two of three notary keys can send all of it to any address. Someone with a quantum computer who recovers two of those keys takes every deposit. The contract has no owner and no upgrade, and the notaries can only be replaced by more ECDSA keys.

## Evidence

- The [source](https://etherscan.io/address/0xd29d3843304f1dd43ca686ef4f6100e03bb6b186#code) recovers each approval with ECDSA and accepts only a stored notary.
- [Two of the three notaries](https://etherscan.io/address/0xd29d3843304f1dd43ca686ef4f6100e03bb6b186#readContract) are enough.
- [withdraw](https://etherscan.io/address/0xd29d3843304f1dd43ca686ef4f6100e03bb6b186#code) sends any amount to any address on those signatures alone; rotate, on the same signatures, only installs more addresses.

## Reviewer notes

### Mechanism

withdraw (line 464 of the published file) takes a destination, an amount and the notaries' signatures, and _requireQuorum (line 593) recovers each one with OpenZeppelin ECDSA.recover. Any caller can send it. release needs the recipient's own signature too, but a forger can name its own address there. rotate stores a new list of addresses that must again sign with ECDSA, so no caller can move the contract to another scheme. A single notary can pause for 72 hours; the same two signatures lift the pause. No notary has sent a transaction, and each signed on chain in the withdrawals and voids already made, so their public keys can be recovered from those signatures.

### Checks

- eth_getCode at block 26,720,000: 9,900 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify for 0xd29d3843304f1dd43ca686ef4f6100e03bb6b186: verified, name BridgeEscrow
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- Forgery run: two test keys written over the first two notaries, 20 USDC written to the escrow's balance; the call passes, and is refused with the real notaries.
- Ruled out: an owner, an upgrade, another way for users to leave: a refund needs the notaries too.
- Deposits so far come to 31.96 USDC by the counters, all withdrawn since; the cap is 50 USDC, and the notaries can raise it.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740; skylenet's scan named it too (its lead on that task).
- 2026-12-28: deposits, withdrawals, the cap and the balance are now read (#6034).
