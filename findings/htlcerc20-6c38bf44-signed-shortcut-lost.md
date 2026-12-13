---
id: htlcerc20-6c38bf44-signed-shortcut-lost
format: 2
title: Claim addresses lose their signed redeems once they take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed paths stop when the claim address takes real code; the direct redeem still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  name: HTLCErc20
  code: verified
  code_url: https://etherscan.io/address/0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748#code
  copies: 1
  upgradeable: 'no'
  admin: '0x64ed26195a557b87fca6461263944cf23ffd5782'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 90
impact: liveness
action: Tell claim addresses that signed redeems stop once their account takes real code; an EIP-7702 delegation
  keeps them and redeem still works.
evidence_level: source
checks:
- id: sel-redeem
  selector: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  fn: redeem(bytes32,uint256,address,address,uint256)
  says: the code has a redeem function that takes no signature
  for:
  - evidence-2
- id: sel-redeem-sig
  selector: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  fn: redeemBySig(bytes32,uint256,address,address,uint256,address,address,uint256,bytes32,uint8,bytes32,bytes32)
  says: the code has the signed redeem
  for:
  - what
- id: create-pulls
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: src/HTLCErc20.sol
  line: 605
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: creating a swap pulls the tokens into the contract
  for:
  - what
- id: redeem-direct
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: src/HTLCErc20.sol
  line: 225
  has: SwapKey key = _key(preimageHash, amount, token, sender, msg.sender, timelock);
  says: redeem looks the swap up with the caller as the claim address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: redeem-pays-caller
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: src/HTLCErc20.sol
  line: 235
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: redeem pays the caller
  for:
  - evidence-2
- id: sig-digest
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: src/HTLCErc20.sol
  line: 278
  has: msg.sender, destination, sweepToken, minAmountOut, callsHash
  says: the signed redeem names the caller in the digest
  for:
  - evidence-1
  - what
- id: sig-recover
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: src/HTLCErc20.sol
  line: 282
  has: claimAddress = ECDSA.recover(digest, v, r, s);
  says: the claim address is recovered from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-key
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: src/HTLCErc20.sol
  line: 285
  has: SwapKey key = _key(preimageHash, amount, token, sender, claimAddress, timelock);
  says: the recovered address is the swap's claim address
  for:
  - evidence-1
  - what
- id: sig-pays-caller
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: src/HTLCErc20.sol
  line: 296
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: the signed redeem pays the caller, not the signer
  for:
  - evidence-1
  - what
- id: refund-sig
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: src/HTLCErc20.sol
  lines:
  - 392
  - 397
  has: claimAddress = ECDSA.recover(digest, v, r, s);
  says: the early refund recovers the claim address from a signature over the caller as sender
  for:
  - what
- id: refund-timelock
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: src/HTLCErc20.sol
  line: 565
  has: if (block.timestamp < timelock) revert TimelockNotExpired();
  says: a refund without a signature needs the timelock to have passed
  for:
  - what
- id: ecdsa-zero
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns no address is an error
  for:
  - evidence-3
  - what
- id: ecdsa-throw
  source: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 169
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that error
  for:
  - evidence-3
  - justification
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address when the recovered account has real code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: sig-live
  call: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xa2aa3de111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000018084fba666a33d37592fa2633fd49a74dd93a8800000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000077359400000000000000000000000000333333333333333333333333333333333333333300000000000000000000000018084fba666a33d37592fa2633fd49a74dd93a8800000000000000000000000000000000000000000000000000000000000000004444444444444444444444444444444444444444444444444444444444444444000000000000000000000000000000000000000000000000000000000000001b9339aba5d002cdf5ef9037cfe5a52a042a565e46e7498131ef9faf1a0091016b0e11e4abd67b3ffd9c5a874f5d8734527a486535f734f866bbec62b31bdb5c07'
  reverts_with: '0x28c6a0cc110981002a86d546747f2464b8428bc2961699a4af16b829c92742ba17ac1dab0000000000000000000000000000000000000000000000000000000000000000'
  says: a signature by a fresh key is recovered and becomes the claim address in the swap key
  for:
  - notes
- id: sig-bad
  call: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xa2aa3de111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000018084fba666a33d37592fa2633fd49a74dd93a8800000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000077359400000000000000000000000000333333333333333333333333333333333333333300000000000000000000000018084fba666a33d37592fa2633fd49a74dd93a8800000000000000000000000000000000000000000000000000000000000000004444444444444444444444444444444444444444444444444444444444444444000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers no address reverts the signed redeem
  for:
  - evidence-3
  - what
- id: direct-redeem
  call: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  fn: redeem(bytes32,uint256,address,address,uint256)
  args:
  - '0xa6ba098a44d982f1dde8f5060cbf9c5c5d3029883b5fac4aac60c5dbec939206'
  - 705431747260340
  - '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  - '0x234370a3154c7ec5517d2d8f37836df14a7df4b8'
  - 1796781650
  from: '0x5ce278aaec6d9fa67bfcaf98512fe5175dfeebac'
  reverts_with: '0x28c6a0cc36ef220fac9036c6273e9cd72bf6f6dc822fca30913c613b83db25fe38b7881a0000000000000000000000000000000000000000000000000000000000000002'
  says: the swap keyed on the caller as claim address is already redeemed, so the direct call is that address's
    own
  for:
  - notes
- id: log-created
  logs: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  topic: '0x127ba86dffa89675eb78a2ca7203c29f865789ebec607b9424ed9f8d3d533e9f'
  from: 26438819
  to: 26438819
  count: 1
  has: '0x0000000000000000000000005ce278aaec6d9fa67bfcaf98512fe5175dfeebac'
  says: a swap was created with 0x5ce278aaec6d9fa67bfcaf98512fe5175dfeebac as its claim address
  for:
  - notes
- id: log-redeemed
  logs: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  topic: '0x935f11873f0f4154186d30d8d4181c7694ac59f800873f9c44b0a5122043660a'
  from: 26438852
  to: 26438852
  count: 1
  has: '0x36ef220fac9036c6273e9cd72bf6f6dc822fca30913c613b83db25fe38b7881a'
  says: a swap was redeemed at this contract in that block
  for:
  - notes
- id: tx-redeem
  tx: '0x79a3de54e7b09bcf22f9628871085be00607a7d7c59f7a141922aa2ae0806e8c'
  to: '0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748'
  ok: true
  says: a transaction to this contract succeeded in that block
  for:
  - notes
- id: claim-delegation
  code: '0x5ce278aaec6d9fa67bfcaf98512fe5175dfeebac'
  is: delegation
  target: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  says: the claim address of the swap settled here runs an EIP-7702 delegation
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c38bf44, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HTLCErc20 pays a swap''s ERC-20 to the claim address: redeemBySig recovers the claim address
    over a digest naming the caller and pays the caller, refundBySig and rehash use the same shape, and ECDSA.recover
    reverts ECDSAInvalidSignature on an empty recovery, so a claim address that takes real code loses the signed
    paths while redeem (msg.sender as the claim address) and a post-timelock refund still work. Re-rated LOW to
    INFORMATIONAL (migration notice, PQ-19); nothing is locked. The claim address in use, 0x5ce278aa, already has
    an EIP-7702 delegation, which still recovers. The sibling sender-gas row was removed earlier today because the
    failing transaction calls the DelegationManager; this card cites no replay. Refuter agreed; no corrections.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemBySig recovers the claim address over a digest naming the caller and pays it, redeem needs no signature and pays the caller, and an empty recovery reverts, so only the signed paths close."
  claims: "cce42b9a04b1e3d0fd06dd063a1b5b45bf482a3a2545097659d71d014dbf429b"
related: []
---

## What happens

This contract holds ERC-20 tokens until the claim address redeems them or the sender refunds after the timelock. The claim address can redeem by signing for a relayer, or call redeem itself. Once it takes real code its signatures stop counting: the signed paths close, the direct call stays.

## Evidence

- [redeemBySig](https://etherscan.io/address/0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748#code) recovers the claim address from an ECDSA signature that names the caller and pays the caller.
- [redeem](https://etherscan.io/address/0x6c38bf44a327bf36bfbefcedc514c0fb3fec6748#code) needs no signature: it takes the caller as the claim address and pays it.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns no address when the recovered account has real code, and this code reverts on that answer.

## Reviewer notes

### Mechanism

redeem (HTLCErc20.sol 215-236) builds the swap key with msg.sender as the claim address (line 225) and pays msg.sender (line 235). redeemBySig (257-297) builds an EIP-712 digest from TYPEHASH_REDEEM over the swap terms, msg.sender, destination, sweepToken, minAmountOut and callsHash (line 278), recovers the claim address with ECDSA.recover (line 282), looks the swap up under that claim address (line 285) and pays the caller (line 296). refundBySig (381-407) recovers the claim address from a digest over msg.sender as the sender (392-397) and lets the sender take the tokens before the timelock; rehash (437-474) uses the same signature shape. ECDSA.recover (ECDSA.sol 160-163) reverts with ECDSAInvalidSignature when ecrecover returns no address (148-151). Under EIP-8151 that is what an account with real code returns, so the three signed functions revert for such a claim address, while redeem, which takes msg.sender, still works and refund/refundFor need no signature once the timelock has passed (line 565). The runtime code holds no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other code-aware path for a claim address with real code: neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: the source calls the compiler's ecrecover, which forwards all gas, and no gas amount is named in the code, so nothing here fails on activation day by itself.
- Ruled out: the replay of 0xe898643d9101e05e954485370cbc2541330a740bbbda1715790ee8deb2be38ce in the dossier: its top-level call is to 0xdb9B1e94B5b69Df7e401DDbedE43491141047dB3 (a delegation manager, selector 0xcef6d209) which routes to this contract, so a failure in it is not shown to be this contract's own check; not cited, and the card rests on source.
- Ruled out: the address being unused implementation code: it is not a proxy, and swaps settle here (a swap created for claim address 0x5ce278aaec6d9fa67bfcaf98512fe5175dfeebac, a redeem in block 26,438,852, and a successful transaction to it then).
- Ruled out: a signature another party already held and the contract checks later: it is recovered and used in the same call, a relayed redeem, so this is a notice and not a rated re-check.
- Ruled out: a claim address that has real code today: the claim address of the swaps seen here holds an EIP-7702 delegation, which still recovers, so nothing is broken at the block.
- Ruled out: the sender having no way out: refund and refundFor need no signature once the timelock has passed, and the early refund was always the claim address's to refuse.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
