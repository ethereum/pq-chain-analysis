---
id: stealthpay-39c06e56-signed-shortcut-lost
format: 2
title: Stealth addresses that take real code lose sponsored token withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Works until a stealth address takes real code; that address can still withdraw by calling the contract
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  name: StealthPay
  code: verified
  code_url: https://etherscan.io/address/0x39c06e5630455166aeae0bdedd07eddca765e7ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6098ff31bc843810baa2c2b3d62018fed08d34f7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell recipients whose stealth accounts take real code to withdraw with withdrawToken, called from the stealth
  address itself.
evidence_level: source
checks:
- id: store
  source: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  file: contracts/StealthPay.sol
  lines:
  - 140
  - 147
  has: tokenPayments[_receiver][_tokenAddr] = _amount;
  says: sendToken records the amount for the stealth address and pulls the tokens into the contract
  for:
  - what
- id: payout
  source: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  file: contracts/StealthPay.sol
  lines:
  - 263
  - 272
  has: delete tokenPayments[_stealthAddr][_tokenAddr];
  says: _withdrawTokenInternal clears the stealth address's balance and transfers it to the acceptor
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  file: contracts/StealthPay.sol
  lines:
  - 322
  - 323
  has: 'require(_recoveredAddress != address(0) && _recoveredAddress == _stealthAddr, "StealthPay: Invalid Signature");'
  says: the signed withdrawal requires ecrecover to return the stealth address itself
  for:
  - evidence-1
  - justification
  - what
- id: digest
  source: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  file: contracts/StealthPay.sol
  line: 322
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - what
- id: onbehalf
  source: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  file: contracts/StealthPay.sol
  lines:
  - 199
  - 212
  has: _withdrawTokenInternal(_stealthAddr, _acceptor, _tokenAddr, _sponsor, _sponsorFee, IStealthPayHookReceiver(0),
    "");
  says: withdrawTokenOnBehalf validates the signature, then withdraws the stealth address's balance
  for:
  - evidence-1
- id: direct
  source: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  file: contracts/StealthPay.sol
  lines:
  - 158
  - 160
  has: _withdrawTokenInternal(msg.sender, _acceptor, _tokenAddr, address(0), 0, IStealthPayHookReceiver(0), "");
  says: withdrawToken withdraws the caller's own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-direct
  selector: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  fn: withdrawToken(address,address)
  says: the direct withdrawal is in the runtime code
  for:
  - action
  - evidence-2
- id: sel-onbehalf
  selector: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  fn: withdrawTokenOnBehalf(address,address,address,address,uint256,uint8,bytes32,bytes32)
  says: the signed withdrawal is in the runtime code
  for:
  - evidence-1
- id: no1271
  selector: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime never asks a signer through ERC-1271
  for:
  - notes
- id: allgas
  bytecode: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  has: 5afa
  says: 'the precompile call is GAS followed by STATICCALL: all remaining gas is forwarded'
  for:
  - notes
- id: sweep
  source: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  file: contracts/StealthPay.sol
  lines:
  - 89
  - 92
  has: tollReceiver.transfer(address(this).balance);
  says: collectTolls moves only the contract's ETH; no owner function moves tokens
  for:
  - notes
- id: fork
  source: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  file: contracts/StealthPay.sol
  line: 101
  has: see https://github.com/CryptoAdong/StealthPay-contracts-core/ for more information
  says: the verified source points at a StealthPay repository, not Umbra's
  for:
  - notes
- id: live
  code: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  is: contract
  bytes: 7143
  says: the contract's code is in place at the block
  for:
  - notes
- id: owner
  call: '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  fn: owner()(address)
  is: '0x6098ff31bc843810baa2c2b3d62018fed08d34f7'
  says: who can change the toll settings at the block (not a path to the token payments)
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39c06e5630455166aeae0bdedd07eddca765e7ea'
  is: 10000000000000
  says: 'the ETH the contract holds at the block: collected tolls'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39c06e56, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: StealthPay (verified) pays a sponsored withdrawal only
    when ecrecover returns the stealth address, while withdrawToken pays the stealth address itself with no signature;
    a stealth address that takes real code loses only the sponsored path. No project (the source does not name a
    team that runs it). Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawTokenOnBehalf requires ecrecover == stealth address (line 323); withdrawToken pays the caller directly (lines 158-160)"
  claims: "e7e4ed41331f463993f20dbb694b0f5b97b79f96a988ca1a6f1f35b617a383e2"
related: []
---

## What happens

StealthPay holds token payments for stealth addresses until each address withdraws them. A sponsor can withdraw for a stealth address with its ECDSA signature; one whose account takes real code loses that, but can still withdraw by its own call, and an EIP-7702 delegation keeps working.

## Evidence

- [withdrawTokenOnBehalf](https://etherscan.io/address/0x39c06e5630455166aeae0bdedd07eddca765e7ea#code) pays out only when ecrecover returns the stealth address named in the call.
- [withdrawToken](https://etherscan.io/address/0x39c06e5630455166aeae0bdedd07eddca765e7ea#code) pays out the same balance, with no signature, when the stealth address calls it itself.

## Reviewer notes

### Mechanism

sendToken records tokenPayments[receiver][token] and pulls the tokens in (lines 139-147); sendEth forwards ETH to the receiver at once and keeps only the toll (lines 111-121), so the signed path concerns tokens only. withdrawTokenOnBehalf and withdrawTokenAndCallOnBehalf call _validateWithdrawSignature, which hashes chain id, this address, acceptor, token, sponsor, fee, hook and data under the eth_sign prefix, recovers with ecrecover and requires the result to be non-zero and equal to _stealthAddr (lines 313-323); then _withdrawTokenInternal deletes the balance and pays acceptor and sponsor (lines 263-276). withdrawToken and withdrawTokenAndCall run the same _withdrawTokenInternal with msg.sender as the stealth address and no signature (lines 158-177). Under EIP-8151 a stealth address with real code recovers nothing, so its sponsored withdrawals revert with 'Invalid Signature'; its own call still withdraws. The only staticcall in the runtime (the precompile call) forwards all remaining gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: the runtime's only STATICCALL is preceded by GAS (offset 0x14c5), so all gas is forwarded.
- Ruled out: an ERC-1271 path for stealth addresses with code: the runtime has no isValidSignature selector and the signed functions compare the recovered address only.
- Ruled out: an owner or collector path that moves token payments: the owner functions set toll, tollCollector and tollReceiver (lines 66-84), and collectTolls sends only the contract's ETH to tollReceiver (lines 89-92).
- Ruled out: signature-rechecked: the signature is checked in the same call that uses it; no other party holds it and acts on it first.
- Ruled out: Umbra's own deployment: the old note called it Umbra; the verified contract is named StealthPay and its comment points at a CryptoAdong repository (line 101), so no project is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
