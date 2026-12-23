---
id: bridgevault-6c70c6a2-sender-gas-limits
format: 2
title: BridgeVault redeems sent with gas limits set before EIP-8151 can run out
status: candidate
severity: LOW
justification: A real redeem left 1,066 gas spare; a replayed one used 9,300 more under EIP-8151. Its sender sets
  the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  name: BridgeVault
  code: verified
  code_url: https://etherscan.io/address/0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5'
value:
  usd: 103774
  whose: mixed
  basis: held
activity:
  txs_90d: 79
impact: liveness
action: Re-estimate redeem gas limits after EIP-8151 activates; a redeem that runs out of gas can be sent again
  with more.
evidence_level: source
checks:
- id: recover
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 97
  has: address recovered = ECDSA.recover(message, signatures[i]);
  says: redeem recovers each signature with ECDSA
  for:
  - action
  - evidence-3
  - what
- id: match
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 99
  has: if (recovered == signers[j] && !usedSignatures[j]) {
  says: a recovery counts only when it is a stored signer not yet counted
  for:
  - what
- id: threshold
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 117
  has: require(validSignatures >= k, 'Invalid or insufficient valid signatures');
  says: redeem requires k valid signer signatures
  for:
  - what
- id: k
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: k()(uint256)
  args: []
  is: '3'
  says: the threshold k is three signatures
  for:
  - what
- id: opid-check
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 87
  has: require(!executedOpIds[keccak256(abi.encodePacked(burnOpId))], 'Operation already executed');
  says: redeem refuses a burn id already executed
  for:
  - action
- id: opid-set
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 118
  has: executedOpIds[keccak256(abi.encodePacked(burnOpId))] = true;
  says: the burn id is marked only in a redeem that completes
  for:
  - action
- id: pay
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 122
  has: IERC20(tokenContract).safeTransfer(recipient, redeemableAmount);
  says: a valid redeem pays the recipient from the vault
  for:
  - whose
- id: lock
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 73
  has: IERC20(tokenContract).safeTransferFrom(msg.sender, address(this), amount);
  says: lock pulls the users' tokens into the vault
  for:
  - whose
- id: withdrawfees
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  lines:
  - 180
  - 186
  has: uint amount = fees[token];
  says: withdrawFees pays out only the accrued fees, which are the operator's
  for:
  - whose
- id: fees-usdc
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: fees(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '520269376'
  says: accrued USDC fees are about 520 USDC
  for:
  - whose
- id: ecdsa139
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile
  for:
  - evidence-3
  - what
- id: ecgas
  bytecode: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  has: 9182805260015afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - justification
  - what
- id: tx-tight
  tx: '0xf9158a43d80b1047c26cb4fce9f81764236cd88af31d4a53f5706a10eaeb35d3'
  to: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  ok: true
  says: a real redeem with limit 122,850 used 121,784 gas and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tight-sender
  code: '0x8e272640d66ffbc657fb8c856278a4ff17b3e937'
  is: empty
  says: that redeem's sender and recipient is a plain account that sets its own limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tight-nonce
  nonce: '0x8e272640d66ffbc657fb8c856278a4ff17b3e937'
  is: 438
  says: that sender has nonce 438 at the block
  for:
  - notes
- id: tx-other
  tx: '0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9'
  to: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  ok: true
  says: the replayed redeem was sent to this vault and succeeded
  for:
  - evidence-2
- id: r-today
  replay: '0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9'
  run: today
  ok: true
  says: the replay reproduces the real receipt, 128,218 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9'
  run: eip8151
  ok: true
  says: under EIP-8151 the redeem passes using 137,518 gas, 9,300 more
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6c70c6a2-gas, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BridgeVault: users send their own redeems and set the limits; redeem does three cold recoveries (k=3)
    with all remaining gas, no fixed gas. Redeem 0xf915... (limit 122,850, used 121,784) has 1,066 spare against
    +9,300 under EIP-8151 (a refuter''s state-override run succeeds at 122,850 and reverts at 113,550); the replayed
    0x96cd... used 9,300 more and passed within its 193,965 limit. LOW PQ-18, liveness, candidate (0xf915 has no
    replay). A reverted redeem can be resent (burn id marked only after the signatures). Refuter agreed with no
    objection.'
related: []
---

## What happens

BridgeVault recovers redeem signatures with ECDSA, given all remaining gas, until three stored signers match. A real redeem used 121,784 of its 122,850 gas limit. A replayed redeem used 9,300 more under EIP-8151, so a limit this tight set before activation runs out.

## Evidence

- [A real redeem](https://etherscan.io/tx/0xf9158a43d80b1047c26cb4fce9f81764236cd88af31d4a53f5706a10eaeb35d3) succeeded with 1,066 gas to spare, sent by its recipient, an account without code.
- [Another redeem](https://etherscan.io/tx/0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9), replayed, used 128,218 gas today and 137,518 under EIP-8151, within its own limit.
- [redeem](https://etherscan.io/address/0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b#code) calls the ecrecover precompile with all remaining gas; no gas amount is fixed in the code.

## Reviewer notes

### Mechanism

redeem (BridgeVault.sol 77-125) calls ECDSA.recover for each signature (97) until k stored signers match (99-112); k is 3 at the block. ECDSA.tryRecover calls ecrecover (ECDSA.sol 139), compiled as a STATICCALL to address 1 with all remaining gas, so no amount is fixed in the code. Anyone may send redeem; the recipient is in the signed message. Tx 0xf9158a43d80b1047c26cb4fce9f81764236cd88af31d4a53f5706a10eaeb35d3 (block 26,383,587) is a direct redeem of 5,936,856 USDC units to 0x8e272640d66ffbc657fb8c856278a4ff17b3e937, sent by that recipient (no code, nonce 438 at the block) with four signatures, an empty access list and a gas limit of 122,850; it used 121,784. The replayed redeem 0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9 (block 26,371,961, also sent by its recipient, limit 193,965) used 128,218 gas today and 137,518 under EIP-8151: 9,300 more, three cold recoveries at 3,100 each. A redeem needing the same three recoveries with 1,066 spare would run out. A redeem that reverts leaves its burn id unexecuted (87, 118), so it can be sent again with a higher limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 with all remaining gas (bytecode), so this is not a fixed-gas card.
- Ruled out: another signed step in 0xf9158a43d80b1047c26cb4fce9f81764236cd88af31d4a53f5706a10eaeb35d3: it calls this vault directly with redeem only, and the vault's signers have no code, so a failure would come from the gas limit alone.
- Ruled out: a lasting stop: a limit estimated after activation includes the dearer recovery, and the replayed redeem passes under EIP-8151 with its own limit; only limits set before activation with less than the added cost to spare fail.
- Ruled out: the old card's statement that 0xf9158a43d80b1047c26cb4fce9f81764236cd88af31d4a53f5706a10eaeb35d3 was executed with more gas: no replay of it is in this dossier, so nothing here cites one.
- Ruled out: the signers' migration notice is the separate card bridgevault-6c70c6a2-rotate-signer-before-migrating; not folded here.

### Questions

- No replay of 0xf9158a43d80b1047c26cb4fce9f81764236cd88af31d4a53f5706a10eaeb35d3 (block 26,383,587) is in this dossier: scan.families.5ac31e7217d4e1673aba6e48aecbf520.replays lists only 0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9, which passes under EIP-8151. If the study holds its today, eip8151 and eip8151_more_gas runs, please copy them in; until then that it fails rests on 1,066 spare against the 9,300 the other replay added, that more gas fixes it rests on the code forwarding all gas, and the action gives no figure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
