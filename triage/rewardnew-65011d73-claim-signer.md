---
id: rewardnew-65011d73-claim-signer
format: 2
title: RewardNew pays any token claim signed by one forgeable ECDSA key
status: candidate
severity: MEDIUM
justification: One ECDSA key signs every claim of any token; the fix is an upgrade by the owner's proxy admin.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x65011d7322dd36dd3c2c38fccaf7503406a740ba"
  name: "RewardNew"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x65011d7322dd36dd3c2c38fccaf7503406a740ba#code
  proxy_of: "0x0ad61bf2c86b19dc55d85819219e4b897beebbcc"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x29064c0cfc36e077897fa7c465c87f98e43b1787"
value:
  usd: 16942
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the claim check to a post-quantum scheme, or withdraw the ETH until then.
evidence_level: source
checks:
- id: pay
  source: "0x0ad61bf2c86b19dc55d85819219e4b897beebbcc"
  file: contracts/RewardNew.sol
  line: 76
  has: "TransferHelper._transferToken(_paymentToken, _amount, address(this), _msgSender());"
  says: claim pays the signed amount of the signed token, or ETH, to the caller
  for: [what]
- id: verify-call
  source: "0x0ad61bf2c86b19dc55d85819219e4b897beebbcc"
  file: contracts/RewardNew.sol
  line: 72
  has: "verifySignature(_paymentToken, _msgSender(), _amount, _expiredTime, _nonce, _signature),"
  says: claim requires the signature over the token, caller, amount, expiry and nonce
  for: [what, evidence-1]
- id: recover
  source: "0x0ad61bf2c86b19dc55d85819219e4b897beebbcc"
  file: contracts/RewardNew.sol
  line: 120
  has: "address recovered = ECDSA.recover(signHash, signature);"
  says: the signature is recovered with ECDSA
  for: [what, evidence-1]
- id: cmp
  source: "0x0ad61bf2c86b19dc55d85819219e4b897beebbcc"
  file: contracts/RewardNew.sol
  line: 121
  has: "return recovered == verifier;"
  says: the recovered address must be the one stored verifier
  for: [what, evidence-1, justification]
- id: verifier
  call: "0x65011d7322dd36dd3c2c38fccaf7503406a740ba"
  fn: verifier()(address)
  is: "0x0b20540f0f923052d62cc7f9274b7d2de8d5f8bb"
  says: the stored verifier key at the block
  for: [what, notes]
- id: verifier-code
  code: "0x0b20540f0f923052d62cc7f9274b7d2de8d5f8bb"
  is: empty
  says: the verifier is a plain account
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x65011d7322dd36dd3c2c38fccaf7503406a740ba"]
  is: "12049837131742500000"
  says: the contract holds 12.05 ETH
  for: [what, evidence-2]
- id: forged
  call: "0x65011d7322dd36dd3c2c38fccaf7503406a740ba"
  data: "0xcf5034600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a7399f074ed2d4a000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000b8d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041502705722fd7b3315a7cc294ec372b7b3655033514b301f125197c343d9742323876503d18db5955e6ccf6fa9e8bf019373eea00631ee70dd9a86ccde167d6351c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0x65011d7322dd36dd3c2c38fccaf7503406a740ba":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000097": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: ""
  says: with a test key as the verifier, its signed claim of all the ETH to a new address succeeds
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0x65011d7322dd36dd3c2c38fccaf7503406a740ba"
  data: "0xcf5034600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a7399f074ed2d4a000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000b8d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041502705722fd7b3315a7cc294ec372b7b3655033514b301f125197c343d9742323876503d18db5955e6ccf6fa9e8bf019373eea00631ee70dd9a86ccde167d6351c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: Invalid signature
  says: the same claim with the real verifier in place reverts
  for: [evidence-2]
- id: owner
  call: "0x65011d7322dd36dd3c2c38fccaf7503406a740ba"
  fn: owner()(address)
  is: "0xb36b80bf2f275909c983243d838db9c8f0dbfd3c"
  says: the owner of the contract
  for: [evidence-3, notes]
- id: pa-owner
  call: "0x29064c0cfc36e077897fa7c465c87f98e43b1787"
  fn: owner()(address)
  is: "0xb36b80bf2f275909c983243d838db9c8f0dbfd3c"
  says: the same account owns the proxy admin
  for: [admin, evidence-3, action]
- id: owner-code
  code: "0xb36b80bf2f275909c983243d838db9c8f0dbfd3c"
  is: empty
  says: the owner is a plain account
  for: [evidence-3]
- id: upgrade-owner
  call: "0x29064c0cfc36e077897fa7c465c87f98e43b1787"
  data: "0x99a88ec400000000000000000000000065011d7322dd36dd3c2c38fccaf7503406a740ba0000000000000000000000000ad61bf2c86b19dc55d85819219e4b897beebbcc"
  from: "0xb36b80bf2f275909c983243d838db9c8f0dbfd3c"
  is: "0x"
  says: the owner can upgrade the contract through the proxy admin at the block
  for: [action, justification, evidence-3]
- id: upgrade-other
  call: "0x29064c0cfc36e077897fa7c465c87f98e43b1787"
  data: "0x99a88ec400000000000000000000000065011d7322dd36dd3c2c38fccaf7503406a740ba0000000000000000000000000ad61bf2c86b19dc55d85819219e4b897beebbcc"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "Ownable: caller is not the owner"
  says: another account cannot upgrade
  for: [evidence-3]
- id: set-verifier
  source: "0x0ad61bf2c86b19dc55d85819219e4b897beebbcc"
  file: contracts/RewardNew.sol
  line: 44
  has: "function setVerifier(address _verifier) external onlyOwner {"
  says: only the owner can change the verifier
  for: [evidence-3]
- id: wd-owner
  call: "0x65011d7322dd36dd3c2c38fccaf7503406a740ba"
  data: "0xd9caed120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b36b80bf2f275909c983243d838db9c8f0dbfd3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xb36b80bf2f275909c983243d838db9c8f0dbfd3c"
  is: "0x"
  says: the owner can withdraw ETH without a signature
  for: [notes, action]
- id: wd-other
  call: "0x65011d7322dd36dd3c2c38fccaf7503406a740ba"
  data: "0xd9caed120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b36b80bf2f275909c983243d838db9c8f0dbfd3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "Ownable: caller is not the owner"
  says: another account cannot withdraw
  for: [notes]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature requires ECDSA.recover == verifier; checks re-read ok; whose kept open as a question"
  claims: "6c78cd113454649047be165e8222ea1c7712a7eed83493411be94ea10a67094f"
related:
- rewardnew-65011d73-rotate-signer-before-migrating
---

## What happens

RewardNew pays the caller any token, or ETH, in the amount a claim names, when the claim is signed by one stored verifier key, checked with ECDSA only. It holds 12.05 ETH. A quantum attacker who recovers that key can sign claims of what it holds to fresh addresses.

## Evidence

- [verifySignature](https://etherscan.io/address/0x0ad61bf2c86b19dc55d85819219e4b897beebbcc#code) recovers each claim signature with ECDSA and accepts only the stored verifier.
- On [this contract](https://etherscan.io/address/0x65011d7322dd36dd3c2c38fccaf7503406a740ba), with a test key as the verifier, a claim of all 12.05 ETH to a new address succeeds; with the real verifier in place, it reverts.
- [The owner](https://etherscan.io/address/0xb36b80bf2f275909c983243d838db9c8f0dbfd3c), a plain account, owns the proxy admin and can upgrade the contract, change the verifier or withdraw.

## Reviewer notes

### Mechanism

Transparent proxy of verified RewardNew. claim(token, amount, expiry, nonce, signature) requires a nonzero amount, an unexpired signature and a signature not used before, then verifySignature hashes (chain id, token, caller, amount, expiry, nonce), wraps it as an Ethereum signed message, recovers it with OpenZeppelin ECDSA 4.7.3 (65-byte signatures only) and requires the verifier (slot 151). It then pays the caller from the contract's own balance. There is no pause. setVerifier and withdraw are onlyOwner.

### Checks

- Block 26,638,000: verifier 0x0b20…f8bb (no code); owner 0xb36b…3c (no code, nonce 51) also owns the proxy admin.
- A claim built with private key 1 (0x7e5f4552) for all 12,049,837,131,742,500,000 wei to 0x…beef, sent from 0x…beef, succeeds with slot 151 set to that key and reverts 'Invalid signature' without it.
- Upgrade through the proxy admin and withdraw succeed from the owner and revert 'Ownable: caller is not the owner' from 0x…beef.

### Questions

- whose: the owner or admin can withdraw the balance, which shows who controls it, not whose it is; who funded it and whose the unclaimed balance is are not read.

### History

- 2026-12-16: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999). MEDIUM stands (only an ECDSA signer is accepted); stays a candidate because the finder's whose rested on owner control.
