---
id: nonkiclaim-2fc04781-fixed-signer
format: 2
title: NONKI rewards lock up if the fixed claim signer moves to real code
status: confirmed
severity: CRITICAL
justification: The signer is fixed in the code and its signature is the way NONKI leaves; only its migration breaks
  claims.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  name: NonkiClaim
  code: verified
  code_url: https://etherscan.io/address/0x2fc04781b8afe45f122f86ff0f862d65995ef004#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33e6ac18e249e0f6295809c350a99fb3ba2e4869'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Before the signer's account takes real code, move the unpaid NONKI by a signed claim to a new contract with
  a replaceable signer.
evidence_level: source
checks:
- id: signer-fixed
  source: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  file: NonkiClaim.sol
  line: 402
  has: address public signerAddress = 0x75Ee558520271CAe5128980149dE5f0B2D12C292;
  says: the signer is written into the code as an initial value; no later line assigns it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-sig
  source: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  file: NonkiClaim.sol
  lines:
  - 423
  - 425
  has: require(signerAddress == recoverAddress(_message, signature), "Invalid signature provided");
  says: a claim reverts unless the recovered address is the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-sender
  source: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  file: NonkiClaim.sol
  line: 418
  has: require(userTo == msg.sender
  says: the user named in the signed message must send the claim
  for:
  - evidence-1
  - what
  - whose
- id: claim-pay
  source: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  file: NonkiClaim.sol
  lines:
  - 427
  - 436
  has: nonkiToken.transfer(userTo, atokens * 10**18);
  says: a claim pays the signed amount of the reward token to the user; both branches do so
  for:
  - action
  - what
  - whose
- id: claim-min
  source: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  file: NonkiClaim.sol
  line: 419
  has: require(atokens >= rewardAmountPerDay
  says: the signed amount has a minimum; the claim function sets no maximum
  for:
  - action
- id: recover
  source: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  file: NonkiClaim.sol
  lines:
  - 469
  - 470
  has: require(signer != address(0), "invalid signature");
  says: the signature is recovered with ecrecover, and an empty answer reverts
  for:
  - evidence-1
  - justification
  - what
- id: owner-setters
  source: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  file: NonkiClaim.sol
  lines:
  - 439
  - 445
  has: nonkiToken = INonki(_token);
  says: the owner's two setters change the reward token and the minimum amount, not the signer, and move no tokens
  for:
  - justification
  - what
- id: signer-now
  call: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  fn: signerAddress()(address)
  is: '0x75ee558520271cae5128980149de5f0b2d12c292'
  says: the signer the contract trusts at the block
  for:
  - evidence-1
- id: signer-code
  code: '0x75ee558520271cae5128980149de5f0b2d12c292'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: token
  call: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  fn: nonkiToken()(address)
  is: '0xb0876828319a9d9961703564e62aba5e030d784d'
  says: the reward token is set to NONKI
  for:
  - evidence-2
  - what
- id: balance
  call: '0xb0876828319a9d9961703564e62aba5e030d784d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  is: 56031250000000000000000000
  says: the contract holds 56,031,250 NONKI
  for:
  - action
  - evidence-2
  - what
  - whose
- id: supply
  call: '0xb0876828319a9d9961703564e62aba5e030d784d'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the supply is 100,000,000 NONKI
  for:
  - evidence-2
- id: transfer-ok
  call: '0xb0876828319a9d9961703564e62aba5e030d784d'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x33e6ac18e249e0f6295809c350a99fb3ba2e4869'
  - 10000000000000000000
  from: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  is: true
  says: the token lets this contract send NONKI at the block
  for:
  - notes
- id: open
  call: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  data: '0x1f343ba80000000000000000000000000000000000000000000000000000000062e9e570000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000033e6ac18e249e0f6295809c350a99fb3ba2e486900000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004161ec6917dc7ab9cc5debd399f4109d10cfe2f30d8a27974fb09f83c90880428a4f0dc46799f6fae21730082f4be61a5b6fb9ba26dc3e6f55b6a00e294970c05e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x33e6ac18e249e0f6295809c350a99fb3ba2e4869'
  reverts_with: Invalid signature provided
  says: a claim signed by another key passes every earlier guard at the block and fails at the signature check
  for:
  - notes
- id: claim-tx
  tx: '0x7e23122f06f360b08f224fede4b42c8882d04c68438946cf2af2ff0f113e0ee6'
  to: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  ok: true
  says: a user's signed claim that succeeded
  for:
  - evidence-3
- id: before
  call: '0xb0876828319a9d9961703564e62aba5e030d784d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  is: 56036030000000000000000000
  at: 16941906
  says: NONKI held one block before that claim
  for:
  - evidence-3
- id: after
  call: '0xb0876828319a9d9961703564e62aba5e030d784d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  is: 56031250000000000000000000
  at: 16941907
  says: that claim's block paid out 4,780 NONKI; the balance is the same at the finding's block
  for:
  - evidence-3
- id: tok-transfer
  source: '0xb0876828319a9d9961703564e62aba5e030d784d'
  file: NonkiToken.sol
  lines:
  - 593
  - 605
  has: _balances[sender] = senderBalance - amount;
  says: the token moves a balance through _transfer
  for:
  - what
- id: tok-from
  source: '0xb0876828319a9d9961703564e62aba5e030d784d'
  file: NonkiToken.sol
  lines:
  - 530
  - 538
  has: 'require(currentAllowance >= amount, "ERC20: transfer amount exceeds allowance");'
  says: the token moves another account's balance only with its allowance
  for:
  - what
- id: tok-rewards
  source: '0xb0876828319a9d9961703564e62aba5e030d784d'
  file: NonkiToken.sol
  line: 406
  has: _rewardAmount = 56798700 * 10**18;
  says: the token sets 56,798,700 NONKI aside as rewards
  for:
  - whose
- id: no-approve
  bytecode: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  has: '0x095ea7b3'
  absent: true
  says: the claim contract's code holds no approve selector, so it grants no NONKI allowance
  for:
  - justification
  - what
- id: no-permit
  selector: '0xb0876828319a9d9961703564e62aba5e030d784d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the token has no permit
  for:
  - notes
- id: not-proxy
  storage: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the contract is not an EIP-1967 proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  has: '0x1626ba7e'
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: owner
  call: '0x2fc04781b8afe45f122f86ff0f862d65995ef004'
  fn: owner()(address)
  is: '0x33e6ac18e249e0f6295809c350a99fb3ba2e4869'
  says: the owner at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fc04781, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: NonkiClaim: NONKI claims need a signature of a key fixed in the code, and claimants submit
    it. PQ-17 INFORMATIONAL, funds-locked, unfixed third-party (owner''s 2026-12-19 ruling): a signed claim is the
    only way out for the 56 million NONKI held. The path is open; the last claim found is from March 2023. Refuter
    agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: NonkiClaim: NONKI claims need a signature of a key fixed in the code, and claimants submit it. PQ-17 INFORMATIONAL, funds-locked, unfixed third-p"
  claims: "9007f12eb6ebbfe4c123c6123c124f44e5b8d284838073fa6d6025e487e83693"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "eb951131a0f9bcf1daee8643ded322e443baf48a453481f9c45f2e5836d1344f"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and header facts re-ran ok, no other card covers this issue; the owner's setters do not change the signer and no other function moves the NONKI: CRITICAL by R3/R4."
  claims: "eb951131a0f9bcf1daee8643ded322e443baf48a453481f9c45f2e5836d1344f"
related: []
---

## What happens

Users claim NONKI rewards with a message signed by one key fixed in the code. If that account takes real code, claims revert and the NONKI held here is stuck; an EIP-7702 delegation keeps working. Users send the claims, so they lose and cannot make the signer's account vouch.

## Evidence

- [The claim function](https://etherscan.io/address/0x2fc04781b8afe45f122f86ff0f862d65995ef004#code) requires the recovered address to equal the fixed signer, and the named user to send the call.
- [The contract](https://etherscan.io/token/0xb0876828319a9d9961703564e62aba5e030d784d?a=0x2fc04781b8afe45f122f86ff0f862d65995ef004) holds 56,031,250 of the 100,000,000 NONKI.
- [A user's claim](https://etherscan.io/tx/0x7e23122f06f360b08f224fede4b42c8882d04c68438946cf2af2ff0f113e0ee6) paid out 4,780 NONKI.

## Reviewer notes

### Mechanism

processSignatureAndClaim (lines 417-437) requires userTo == msg.sender, atokens >= rewardAmountPerDay, a day since the user's last claim and a start date not before it. It hashes (startDate, atokens, ctokens, userTo), recovers the signer with ecrecover (line 469; an empty answer reverts at line 470) and requires it to equal signerAddress (line 424). It then transfers atokens, plus ctokens on the first claim, of NONKI to the user. signerAddress is set inline at line 402 and no function assigns it. The owner can only set the reward token, set the minimum amount, and transfer or renounce ownership. The contract has no withdrawal and never approves a spender, and NONKI has no function that moves another holder's balance without an allowance, so the signed claim is the one exit for its NONKI. Once the signer's account has real code, ecrecover returns nothing and claims revert. The user sends the claim and cannot make the signer's account vouch; warming changes only the gas cost.

The path is live by its guards at the block: a probe signed by another key reaches the signature check, the token is set and lets the contract send. The NONKI balance equals the one right after the claim at block 16,941,907 (March 2023); whether anyone claimed since was not read from logs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: signerAddress is assigned only at line 402; the owner's setters (439-445) write other values.
- Ruled out: an upgrade: the EIP-1967 slot is empty, there is no upgradeTo, and the facts found no DELEGATECALL.
- Ruled out: an ERC-1271 path: the selector is absent and recoverAddress (475-493) uses ecrecover alone.
- Ruled out: an owner exit for the NONKI: no function but the claim calls transfer; setRewardToken only changes which token later claims pay.
- Ruled out: a closed path: a probe claim at the block passes the date and amount guards and stops at 'Invalid signature provided'; the token lets the contract send.
- Ruled out: validateSignature (495-500): it stores and returns a recovered address; no claim reads it.
- Ruled out: a later check of a signature already relied on: the signature is checked in the same call that pays.
- Ruled out: the amended vouch: the user, not the signer, sends the claim (line 418).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
