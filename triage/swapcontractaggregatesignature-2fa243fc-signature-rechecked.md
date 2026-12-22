---
id: swapcontractaggregatesignature-2fa243fc-signature-rechecked
format: 2
title: "Swap participant cannot redeem once the swap key's address takes real code"
status: candidate
severity: CRITICAL
justification: "No update path: a participant who delivered on the other chain loses if the swap key's address has code."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-20
block: 26673000
contract:
  address: "0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc"
  name: "SwapContractAggregateSignature"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
  last: 2026-12-12
impact: funds-loss
action: "Redeem promptly, and move to a swap contract that checks the secret by hash, not by a signature of its key."
evidence_level: source
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: redeem-recover
  source: '0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc'
  file: /D/projects/beam/eth_swap_contracts/contracts/SwapContractAggregateSignature.sol
  lines: [38, 40]
  has: 'address signer = ECDSA.recover(ethSignedMessageHash,  abi.encodePacked(r, s, v));'
  says: 'redeem pays only on a signature that recovers to the swap key addressFromSecret'
  for: [what, evidence-1, justification]
- id: redeem-pays
  source: '0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc'
  file: /D/projects/beam/eth_swap_contracts/contracts/SwapContractAggregateSignature.sol
  line: 45
  has: '(bool success, ) = payable(tmp.participant).call{value: tmp.value}("");'
  says: 'a valid redeem pays the locked ETH to the participant'
  for: [what, whose]
- id: refund-after
  source: '0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc'
  file: /D/projects/beam/eth_swap_contracts/contracts/SwapContractAggregateSignature.sol
  lines: [51, 52]
  has: 'require(block.number >= swaps[addressFromSecret].refundTimeInBlocks, "refundTimeInBlocks has not come");'
  says: 'after the timeout the initiator takes the ETH back'
  for: [what, evidence-2, justification]
- id: no-upgrade
  selector: '0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc'
  fn: upgradeTo(address)
  absent: true
  says: 'the contract has no upgrade'
  for: [justification, action]
---

## What happens

This atomic swap pays its locked ETH to the participant only on a signature made by the swap's secret key, and refunds the initiator after a timeout. If that key's address takes real code before the participant redeems, redeem reverts and the initiator takes the ETH back.

## Evidence

- [redeem](https://etherscan.io/address/0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc#code) recovers the signature with ECDSA and pays only when it returns the swap key's address.
- [refund](https://etherscan.io/address/0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc#code) returns the ETH to the initiator once the timeout block is reached.

## Reviewer notes

### Mechanism

initiate (line 17) locks ETH under addressFromSecret for a participant until refundTimeInBlocks. redeem (30-46) is callable only by the participant and recovers an eth_sign signature over the swap terms (ECDSA.recover, OpenZeppelin 3.x, plain ecrecover) and requires it to equal addressFromSecret; refund (49-58) pays the initiator after the timeout. Whoever holds the swap's secret key can sign; the participant relies on that signature after acting on the other chain. Under EIP-8151 a signature of an address with code recovers nothing, so whoever holds the key can give its address code before the participant redeems; redeem then always reverts and the initiator refunds after the timeout. No upgrade or admin path exists.

### Checks

- eth_getCode at block 26,673,000: 2,814 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,673,000: no answer
- Sourcify/Blockscout/Routescan for 0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc: verified, name SwapContractAggregateSignature
- value at block 26,673,000: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=8, last=2026-12-12) given by the caller
- XATU: initiate (0xbc18cc34) and redeem (0x8772acd6) pairs since block 11,815,473; the latest in blocks 26,607,555 to
  26,613,751. The contract holds nothing at the block: every swap seen was redeemed.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26673000.
- 2026-12-20: judged for #4068: PQ-15, not PQ-35, because the contract checks a signature of the key, not the key itself.

### Questions

- Who holds the secret key when the participant redeems? If the initiator generates it and reveals it on the other
  chain (the Beam swap protocol), the initiator can void the participant's redeem by migrating, and anyone who sees the
  revealed key can too; the rating assumes that. If only the participant ever holds it, nobody else can void it.
