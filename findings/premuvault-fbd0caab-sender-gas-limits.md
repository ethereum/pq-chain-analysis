---
id: premuvault-fbd0caab-sender-gas-limits
format: 2
title: Premu withdrawals sent with today's gas limit run out of gas after EIP-8151
status: candidate
severity: LOW
justification: A real withdrawal's limit leaves 170 gas; the change adds 200 to its one warm recovery. Its sender
  sets it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  name: PremuVault
  label: 'Premu: Vaults'
  code: verified
  code_url: https://etherscan.io/address/0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
value:
  usd: 60
  whose: users
  basis: held
activity:
  txs_90d: 243
impact: liveness
action: Have the platform's hot wallet re-estimate the withdrawal gas limit under EIP-8151 before activation.
evidence_level: executed
checks:
- id: w-entry
  source: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  file: src/PremuVault.sol
  line: 130
  has: function withdraw(WithdrawalAuthorization calldata auth, bytes calldata signature)
  says: withdraw takes the platform's authorization and a signature
  for:
  - what
- id: w-recover
  source: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  file: src/PremuVault.sol
  line: 149
  has: address recovered = ECDSA.recover(digest, signature);
  says: the signature is recovered on chain with ECDSA (the ecrecover precompile)
  for:
  - evidence-1
  - what
- id: w-compare
  source: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  file: src/PremuVault.sol
  line: 150
  has: if (recovered != signer) revert InvalidSignature();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: w-pay
  source: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  file: src/PremuVault.sol
  line: 152
  has: USDC.safeTransfer(auth.to, auth.amount);
  says: a valid authorization pays USDC to the address it names
  for:
  - what
- id: no-usdc-rescue
  source: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  file: src/PremuVault.sol
  line: 176
  has: if (address(token) == address(USDC)) revert CannotRescueUSDC();
  says: the owner cannot take USDC out through rescueToken
  for:
  - what
  - whose
- id: ecgas
  bytecode: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the compiled recovery is one STATICCALL to 0x01 given GAS, so no gas amount is fixed in the code
  for:
  - action
  - evidence-1
  - what
- id: signer
  call: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  fn: signer()(address)
  is: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  says: the stored signer at the block is 0xc307c7d8..., the wallet that sends the withdrawals
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  is: delegation
  bytes: 23
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer's account holds an EIP-7702 delegation, so EIP-8151 still recovers it
  for:
  - action
  - evidence-3
  - what
- id: signer-doc
  source: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  file: src/PremuVault.sol
  line: 18
  has: Withdrawals require an EIP-712 authorization signed by the platform
  says: the source says the signer is the platform's hot wallet
  for:
  - what
- id: users
  source: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  file: src/PremuVault.sol
  line: 16
  has: Users deposit USDC permissionlessly
  says: the USDC in the vault is users' deposits
  for:
  - whose
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  is: 59915114
  says: the vault holds 59.915114 USDC at the block
  for:
  - whose
- id: paused
  call: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - what
- id: tx
  tx: '0xe2cf21fab01bde38e5a8d4421f39a124f47987cd1aeeb67750a9c2a13a12fde0'
  to: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  ok: true
  says: 'a real withdrawal sent to this vault by the signer''s wallet in block 26,419,300: limit 111,121, used 105,974,
    succeeded'
  for:
  - evidence-2
  - justification
  - what
- id: least-gas
  call: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  from: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  at: 26419299
  data: '0x4e5c6e4e000000000000000000000000c307c7d81b4267daebbc8f41933c9cde39a4d8e4000000000000000000000000c307c7d81b4267daebbc8f41933c9cde39a4d8e40000000000000000000000000000000000000000000000000000000103ddec55000000000000000000000000000000000000000000000000000001a1de638e4b000000000000000000000000000000000000000000000000000000006afac30c00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004105e2443cba783740f0dd39979024e212ce24707edf600e5e60de239c3f8ecfdf4b7cb5ecfa76e7d972cf278ca13e5c180ff8cc7c1b13f8c5658bff8c1f1499e71c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the same withdrawal's call succeeds at the block before, the run the least-gas figure was bisected from
  for:
  - action
  - justification
- id: r-today
  replay: '0xe2cf21fab01bde38e5a8d4421f39a124f47987cd1aeeb67750a9c2a13a12fde0'
  run: today
  ok: true
  says: replayed today it reproduces the receipt
  for:
  - evidence-2
  - what
- id: r-8151
  replay: '0xe2cf21fab01bde38e5a8d4421f39a124f47987cd1aeeb67750a9c2a13a12fde0'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at the 111,121 limit its sender gave
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery costs 200 more when the recovered account is warm (3,100 cold), and returns nothing
    for real code
  for:
  - evidence-3
  - justification
  - what
- id: r-other
  replay: '0x22efd09ca5bc3eb5789f96792b03bf7d03e827f1dc77f435209b270ef47c6bb5'
  run: eip8151
  ok: true
  says: another withdrawal of the same wallet (limit 111,379) passes under EIP-8151 using 200 more gas (101,374)
  for:
  - notes
- id: set-signer
  source: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  file: src/PremuVault.sol
  line: 158
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - notes
- id: owner
  call: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  fn: owner()(address)
  is: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  says: the owner is the same wallet, so it can replace its own signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbd0caab, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: 'agree: justification: the least-gas check runs the call at the node''s default gas, so it does not itself
    show the 110,951 least limit; the number is right (110,951 succeeds and 110,950 is out of gas at block 26,419,299,
    and restoring the pre-transaction state at block 26,419,300 gives the same 110,951), but no check of a supported
    kind re-runs a gas limit. (the card was edited after this answer)'
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PQ-18, LOW, a candidate because no eip8151_more_gas run is on record. A real withdrawal to PremuVault
    (0xe2cf21..., block 26,419,300, limit 111,121, used 105,974) succeeds today and runs out of gas under EIP-8151
    at that limit: the same call''s least limit is 110,951 at the block before, 170 below what its sender gave it,
    while the recovery the change makes warm adds 200 (the same signer''s other withdrawal 0x22efd09c passes under
    EIP-8151 at exactly +200, 101,174 to 101,374), so 110,951 + 200 exceeds 111,121. The signer is the platform''s
    hot wallet, a 23-byte EIP-7702 delegation to 0x63c0c19a that still recovers; paused is false and withdraw is
    the only USDC exit (rescueToken refuses USDC), and the vault holds 59.915114 USDC. The signer is also the owner,
    so its own migration notice is a separate row and is named in ruled_out, not folded in. The refuter agreed but
    objected that the least-gas check''s says claimed a bisect the check cannot re-run; I changed that says to what
    the call shows and moved the bisect figure into the card''s notes as a measurement, then re-submitted.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real withdrawal to this vault (limit 111,121) succeeds today and runs out of gas under EIP-8151, and the same signer's other withdrawal passes at exactly +200 gas, which is the only change on the path."
  claims: "81bdce63513327f8d1700194b7f26e719248c21b53b75b4fbf8ba66137ce5cbe"
related: []
---

## What happens

The vault pays USDC out only against its signer's authorization, recovered with ecrecover. The signer is the platform's hot wallet, an EIP-7702 delegated account that still recovers. A real withdrawal from it succeeds today and runs out of gas under EIP-8151 at its sender's gas limit.

## Evidence

- [withdraw](https://etherscan.io/address/0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6#code) recovers the signer with ecrecover (line 149) and pays only when it equals the stored signer (line 150).
- [The withdrawal](https://etherscan.io/tx/0xe2cf21fab01bde38e5a8d4421f39a124f47987cd1aeeb67750a9c2a13a12fde0) sent here in block 26,419,300 succeeds today and runs out of gas under EIP-8151.
- [The signer](https://etherscan.io/address/0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4) holds an EIP-7702 delegation, so the change leaves it recovering and only raises the recovery's price.

## Reviewer notes

### Mechanism

withdraw (PremuVault.sol 130-154) refuses an expired or reused authorization, recovers the signature with ECDSA.recover (149), requires the recovered address to equal the stored signer (150) and pays USDC to auth.to (152). rescueToken refuses USDC (176), so that is the only way USDC leaves. The runtime holds one STATICCALL to 0x01, given GAS (runtime offset 5,776), so no gas amount is fixed in the code. At block 26,438,999 signer() and owner() are 0xc307c7d8..., whose code is the EIP-7702 delegation to 0x63c0c19a...; the change still recovers a delegation, so only the price moves: 3,200 instead of 3,000, 200 more, because the recovered account is the transaction's own sender and so warm. Tx 0xe2cf21... (block 26,419,300) is a withdraw from that wallet: limit 111,121, used 105,974. The least gas limit that makes the same call succeed at block 26,419,299 is 110,951, bisected on the gateway's eth_call gas cap; no storage slot is cleared in the transaction, so the 4,977 between the gas used and that least limit is not a refund but gas the 63/64 rule keeps at the nested calls. That leaves 170 under the limit, and the 200 the change adds gives 111,151, 30 over: the replay runs out of gas at 111,121.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code (fixed-gas-recovery): the only STATICCALL to 0x01 is given GAS (runtime offset 5,776), and the study's scan records no gas constant for it.
- Ruled out: the signer's own migration notice: if the signer's account took real code, ecrecover would return nothing and every withdrawal would revert until the owner replaces the signer with setSigner (line 158, owner 0xc307c7d8... at the block). That is a separate row, not folded into this one.
- Ruled out: another contract's transaction: 0xe2cf21... is sent to this vault itself (selector 0x4e5c6e4e = withdraw), and the signature it carries is the vault's own withdrawal authorization (lines 139-150).
- Ruled out: the code being at fault: another withdraw of the same wallet (0x22efd0..., limit 111,379) passes under EIP-8151 using 200 more gas (101,374), so the code works when the limit leaves room.
- Ruled out: a pause or a used authorization blocking a resend: the vault is not paused at the block, and the digest is marked used inside the same call (line 147), so a send that runs out of gas rolls that back and can be resent.
- Ruled out: a second recovery in the transaction: the vault's runtime has one STATICCALL to 0x01, and the transaction's only logs are its Withdrawal and USDC's Transfer.

### Questions

- No eip8151_more_gas run of 0xe2cf21... is on record: does it pass with 300,000 more gas? That more gas fixes it rests on the code giving the recovery all remaining gas (GAS before the STATICCALL), not on a replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
