---
id: vvvvctokendistributor-fae502ab-sender-gas-limits
format: 2
title: VVVVCTokenDistributor claims fail at their senders' limits under EIP-8151
status: candidate
severity: LOW
justification: Claims fail at their senders' limits; the code fixes no gas amount for the recovery, so a new estimate
  fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  name: VVVVCTokenDistributor
  code: verified
  code_url: https://etherscan.io/address/0xfae502ab8fa48189e6037b9b20b810a54d8cec76#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 373
impact: liveness
action: Re-estimate the gas limit of claim transactions after EIP-8151 activates; no replay measures the extra gas
  yet.
evidence_level: executed
checks:
- id: recover
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: contracts/vc/VVVVCTokenDistributor.sol
  line: 201
  has: address recoveredAddress = ECDSA.recover(digest, _params.signature);
  says: claim recovers the claim's signature with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: contracts/vc/VVVVCTokenDistributor.sol
  line: 203
  has: bool isSigner = recoveredAddress == signer;
  says: the recovered address must be the signer
  for:
  - evidence-1
  - what
- id: digest
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: contracts/vc/VVVVCTokenDistributor.sol
  lines:
  - 185
  - 188
  has: CLAIM_TYPEHASH, msg.sender, _params.kycAddress,
  says: the signed digest names the caller, so the signer authorises this caller's claim
  for:
  - what
- id: nonce
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: contracts/vc/VVVVCTokenDistributor.sol
  line: 117
  has: if (_params.nonce != nonces[_params.kycAddress] + 1) {
  says: the claim must carry the KYC address's next nonce
  for:
  - what
- id: pay
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: contracts/vc/VVVVCTokenDistributor.sol
  lines:
  - 133
  - 137
  has: _params.projectTokenProxyWallets[i], msg.sender, _params.tokenAmountsToClaim[i]
  says: the claim pays each amount from the project's proxy wallet to the caller
  for:
  - what
- id: ecrecover
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover reaches the ecrecover precompile
  for:
  - what
- id: gas-all
  bytecode: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the call to the recovery precompile (address 1) is a STATICCALL given GAS: the code fixes no amount for
    it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-a
  tx: '0xdfe565af21565e7e3ddc4452f5f3cd4c43ce8deb37d507ab449a2525788290a9'
  to: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  ok: true
  says: a claim sent straight to this contract succeeded in block 26,375,767
  for:
  - evidence-2
  - what
- id: tx-b
  tx: '0x593009af534f0df3899c39b8479296bd3881c00ab653ba60b0513f8100cbaf4f'
  to: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  ok: true
  says: a second claim, from another sender, succeeded in block 26,344,081
  for:
  - evidence-3
  - what
- id: r-today-a
  replay: '0xdfe565af21565e7e3ddc4452f5f3cd4c43ce8deb37d507ab449a2525788290a9'
  run: today
  ok: true
  says: replayed today it passes as sent and reproduces the receipt (gas used 108,352)
  for:
  - evidence-2
  - what
- id: r-8151-a
  replay: '0xdfe565af21565e7e3ddc4452f5f3cd4c43ce8deb37d507ab449a2525788290a9'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at the 109,365 limit its sender gave
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-today-b
  replay: '0x593009af534f0df3899c39b8479296bd3881c00ab653ba60b0513f8100cbaf4f'
  run: today
  ok: true
  says: replayed today it passes as sent (gas used 91,264)
  for:
  - evidence-3
  - what
- id: r-8151-b
  replay: '0x593009af534f0df3899c39b8479296bd3881c00ab653ba60b0513f8100cbaf4f'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at the 92,209 limit its sender gave
  for:
  - action
  - evidence-3
  - justification
  - what
- id: unpaused
  call: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  fn: claimIsPaused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - notes
- id: signer
  call: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  fn: signer()(address)
  is: '0x3ac623f67553d95322f671ced24877f719b5ae7e'
  says: the signer is 0x3ac623f67553d95322f671ced24877f719b5ae7e at the block
  for:
  - notes
- id: signer-code
  code: '0x3ac623f67553d95322f671ced24877f719b5ae7e'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery costs 3,100 more when the recovered address is cold, and a transaction near its gas
    limit may fail after activation
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fae502ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: VVVVCTokenDistributor, verified source at the address. Two real claim transactions sent straight
    to it succeed today (gas 108,352 and 91,264 against the senders'' limits 109,365 and 92,209) and run out of
    gas under EIP-8151 in the dossier''s replays, so the sender''s limit is what breaks; the contract fixes no gas
    amount (PUSH1 1, GAS, STATICCALL to the precompile), has no ERC-1271 and no delegatecall, and the signer 0x3ac623f6
    is code-less and the claims are unpaused. PQ-18, LOW, candidate: the dossier has no eip8151_more_gas run, so
    ''more gas carries it'' rests on the code forwarding all gas; the card gives the two margins (1,013 and 945)
    and no per-signature figure. Refuter rebuilt the digest from the calldata and agreed.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two real claim txs sent straight to this verified contract succeed today (108,352 of 109,365 and 91,264 of 92,209) and fail under EIP-8151 in the study's replays; the code gives the recovery all gas (PUSH1 1 GAS STATICCALL), so the sender's own limit is what fails. No ERC-1271, no delegatecall, signer code-less, claims unpaused; LOW PQ-18, candidate because no eip8151_more_gas run exists."
  claims: "c1aebc6be7c5550cde761494fb316e891b172caeb7ec81396d02f57daeb6e151"
related: []
---

## What happens

VVVVCTokenDistributor pays a claim from project token wallets when a signature naming the caller and a nonce recovers to its signer. It gives the recovery all but 1/64 of the gas left, fixing no amount. Two claims sent here pass today and run out of gas under EIP-8151 at their senders' limits.

## Evidence

- [claim](https://etherscan.io/address/0xfae502ab8fa48189e6037b9b20b810a54d8cec76#code) recovers the signature with ECDSA and requires the signer; its call to the recovery precompile takes all but 1/64 of the gas left.
- [A claim that passes today](https://etherscan.io/tx/0xdfe565af21565e7e3ddc4452f5f3cd4c43ce8deb37d507ab449a2525788290a9) runs out of gas replayed under EIP-8151 with the limit its sender gave.
- [A second claim](https://etherscan.io/tx/0x593009af534f0df3899c39b8479296bd3881c00ab653ba60b0513f8100cbaf4f), from another sender, does the same.

## Reviewer notes

### Mechanism

claim (contracts/vc/VVVVCTokenDistributor.sol, lines 105-149) takes any caller's claim: it checks the pause flag (106), the array lengths (110-115) and that the nonce is the KYC address's next (117), then calls _isSignatureValid (121; 179-206). That builds an EIP-712 digest over this chain and address, msg.sender (187), the KYC address, token, proxy wallets, amounts, fees, nonce and deadline, recovers it with ECDSA.recover (201) and requires the result to equal signer (203). ECDSA.recover (ECDSA.sol 89) reaches ecrecover (142); the runtime's only call to address 1 is a STATICCALL given GAS (at 0x9ff), so the contract fixes no amount and the extra cost comes out of the sender's gas limit. The rest of claim is the safeTransferFrom loop (132-138) paying msg.sender and the VCClaim event. Both replays call claim directly (selector 0xd718eb85, no proxy): 0xdfe565, block 26,375,767, limit 109,365, used 108,352, margin 1,013; 0x593009, block 26,344,081, limit 92,209, used 91,264, margin 945. Each passes today, reproducing its receipt, and runs out of gas under EIP-8151, using its whole limit. The signer 0x3ac6...ae7e has no code and is not in the access list, so its recovery is cold: 3,100 more, above both margins. No eip8151_more_gas run is in the dossier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only call to address 1 is a STATICCALL given GAS (gas-all), so nothing caps the recovery; the shortfall is the sender's limit.
- Ruled out: another step of the same transaction that checks the same signer: both transactions call claim directly (to = this address) and the rest of the call is the token transfers and the event, with no other signature check.
- Ruled out: a stopped path: claimIsPaused is false at the block (unpaused), and 373 transactions called this address in the 90 days before the block, the last on 2026-11-17.
- Ruled out: the signer's own migration notice: the key is fixed at deployment and cannot be replaced, which is its own card on this address; not folded here.
- Ruled out: the old card's 'passes with more gas': the dossier has no more-gas run, so the card does not say it.
- Ruled out: this address as another contract's code: not a proxy (no proxy_of), 4,849 bytes of verified code, and both transactions call it directly.

### Questions

- Replay 0xdfe565af21565e7e3ddc4452f5f3cd4c43ce8deb37d507ab449a2525788290a9 and 0x593009af534f0df3899c39b8479296bd3881c00ab653ba60b0513f8100cbaf4f with run eip8151_more_gas: the dossier has no more-gas run, so the extra gas each claim needs under EIP-8151 is not measured; that a higher limit lets them pass rests on the recovery call taking all but 1/64 of the gas left.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
