---
id: swapcontractaggregatesignature-2fa243fc-signature-rechecked
format: 2
title: "Swap participant cannot redeem once the swap key's address takes real code"
status: confirmed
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
reviews:
- who: "skylenet:T-01a29d20-3986-71c2-a9bb-d7ba3bf75111, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The initiator generates the one-time key and the participant extracts it from the Beam redeem, so the initiator can void the redeem; no upgrade path exists."
  claims: "5650fd1386de34e31839e9c65c0e9c4e558e1b6e3a8cd4ec2c744ce180c8bf62"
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
- id: initiate-roles
  source: '0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc'
  file: /D/projects/beam/eth_swap_contracts/contracts/SwapContractAggregateSignature.sol
  lines: [24, 27]
  has: 'swaps[addressFromSecret].initiator = msg.sender;'
  says: 'initiate records the sender as the initiator and the named participant'
  for: [what, evidence-3, notes]
- id: swap-roles
  call: '0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc'
  fn: getSwapDetails(address)(uint256,address,address,uint256)
  args: ['0xa2d0ad789551e3fbfbe72cbc01d30710b3d5a96d']
  at: 26613721
  is: ['26616598', '0x3bf7c92ee63a0fbba351761e8cde2f468f177bcd', '0x7a7b2da601283007b427cc73a9e6805968b81174', '200000000000000']
  says: 'the initiate names the one-time key, its initiator and the participant that redeems'
  for: [what, evidence-3, notes]
- id: initiate-tx
  tx: '0x32f8b71aa08811e3644b273fe777f76bb2b3f3ce1d7754f7af96140b78ffcc5b'
  to: '0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc'
  ok: true
  says: 'the initiator opened the swap at block 26613720'
  for: [evidence-3, notes]
- id: redeem-tx
  tx: '0x3366725820b26cf6daffe9dd93ebe86819c98fea5f4ae6e381258c9f3fd3ae3c'
  to: '0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc'
  ok: true
  says: 'the participant redeemed at block 26613751 on a signature by the one-time key'
  for: [what, evidence-3, justification]
- id: beam-secret
  ref: 'https://github.com/BeamMW/beam/blob/8a647d1914c1c7b7d9238a4850c578779e4025f9/wallet/transactions/swaps/bridges/ethereum/ethereum_side.cpp#L48-L63'
  says: 'the Ethereum-side party, not the Beam side, generates the swap secret'
  for: [what, justification, notes]
- id: beam-address
  ref: 'https://github.com/BeamMW/beam/blob/8a647d1914c1c7b7d9238a4850c578779e4025f9/wallet/transactions/swaps/bridges/ethereum/ethereum_side.cpp#L706-L803'
  says: 'the lock names the address of that secret public key; the Beam side gets only the public key'
  for: [what, justification, notes]
- id: beam-reveal
  ref: 'https://github.com/BeamMW/beam/blob/8a647d1914c1c7b7d9238a4850c578779e4025f9/wallet/transactions/swaps/swap_transaction.cpp#L699-L773'
  says: 'the Beam-side participant sends the Ethereum redeem after extracting the secret from the Beam redeem'
  for: [what, justification, notes]
- id: beam-extract
  ref: 'https://github.com/BeamMW/beam/blob/8a647d1914c1c7b7d9238a4850c578779e4025f9/wallet/transactions/swaps/swap_transaction.cpp#L1498-L1532'
  says: 'the secret private key is recovered from the Beam redeem kernel aggregate signature'
  for: [what, justification, notes]
---

## What happens

The initiator locks ETH under a one-time swap key it generates, and the participant redeems with a signature of that key after delivering on Beam. If the key's address takes real code before the redeem, redeem reverts and the initiator takes the ETH back after the timeout.

## Evidence

- [redeem](https://etherscan.io/address/0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc#code) recovers the signature with ECDSA and pays only when it returns the swap key's address.
- [refund](https://etherscan.io/address/0x2fa243fc8f9eaf014f8d6e909157b6a48cee0bdc#code) returns the ETH to the initiator once the timeout block is reached.
- [redeem](https://etherscan.io/tx/0x3366725820b26cf6daffe9dd93ebe86819c98fea5f4ae6e381258c9f3fd3ae3c) pays the participant on a signature by the one-time key the initiator named.

## Reviewer notes

### Mechanism

initiate (line 17) locks ETH under addressFromSecret for a participant until refundTimeInBlocks. redeem (30-46) is callable only by the participant and recovers an eth_sign signature over the swap terms (ECDSA.recover, OpenZeppelin 3.x, plain ecrecover) and requires it to equal addressFromSecret; refund (49-58) pays the initiator after the timeout. The Ethereum-side initiator generates the secret (Beam wallet, ethereum_side.cpp 48-63 and 706-717) and names addressFromSecret in initiate. The Beam-side participant learns it only when the initiator's Beam redeem reveals it, and extracts it from the Beam kernel (swap_transaction.cpp 699-773, 1498-1532). So the initiator holds the key from the start and can give its address code before the participant redeems; anyone reading the Beam chain can too. Under EIP-8151 the signature then recovers nothing, redeem always reverts and the initiator refunds after the timeout. No upgrade or admin path exists.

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
- All 56 redeem calls decoded: each is sent by the participant with a signature by the one-time addressFromSecret named
  in initiate; those key addresses have nonce 0, no code and no balance at the redeem block; 7 addresses act on both sides.
- Beam wallet at 8a647d19: the Ethereum-side initiator generates the secret and sends the lock; the Beam-side
  participant extracts it from the Beam redeem kernel and sends the Ethereum redeem.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26673000.
- 2026-12-20: judged for #4068: PQ-15, not PQ-35, because the contract checks a signature of the key, not the key itself.
- 2026-12-22: confirmed for #4515: the redeem calls show the participant redeems on a signature by the one-time key the
  initiator named; Beam's wallet shows the initiator generates it and the participant extracts it from the Beam
  redeem, so the initiator can void the participant's redeem; the question is answered.
