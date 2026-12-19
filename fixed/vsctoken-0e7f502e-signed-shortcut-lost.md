---
id: vsctoken-0e7f502e-signed-shortcut-lost
format: 2
title: vZAR holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct transfer
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  name: VSCToken
  code: verified
  code_url: https://etherscan.io/address/0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50#code
  copies: 7
  family: 6bb73c30fc7d7b3b9ef1c9c772bb1973
  admin: '0x000000000000000000000000000000000000dead'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 80
impact: liveness
action: Tell holders that signed transfers stop once their account takes real code; a direct transfer keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  file: VSCToken.sol
  line: 1017
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), _proof);
  says: checkProxying recovers the signer of the transfer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  file: VSCToken.sol
  line: 1018
  has: require(signer == _from, "Bad signer");
  says: the recovered address must be the holder whose tokens move
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  file: VSCToken.sol
  line: 70
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns no address reverts
  for:
  - what
- id: relay-check
  source: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  file: VSCToken.sol
  line: 950
  has: checkProxying(from, to, amount, data, nonce, proof);
  says: tokens sent to the token contract with transfer data have their proof checked
  for:
  - what
- id: relay-send
  source: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  file: VSCToken.sol
  line: 955
  has: this.operatorSend(from, to, amount, data, _data);
  says: after the check the token moves the holder's tokens as its operator
  for:
  - what
- id: default-op
  source: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  file: VSCToken.sol
  line: 479
  has: _tokenState.defaultOperators.push(address(this));
  says: the token contract is a default operator of every holder
  for:
  - what
- id: transfer-body
  source: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  file: VSCToken.sol
  line: 720
  has: doSend(msg.sender, msg.sender, _to, _value, "", "", false);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  fn: symbol()(string)
  is: vZAR
  says: the token's symbol is vZAR
  for:
  - what
- id: supply
  call: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  fn: totalSupply()(uint256)
  is: 2039512018466993758484969
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: owner
  call: '0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50'
  fn: owner()(address)
  is: '0x000000000000000000000000000000000000dEaD'
  says: 'the owner is the dead address: no owner function can be called'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e7f502e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: vZAR (VSCToken): the relayed transfer (checkProxying, tokensReceived) moves a holder''s tokens
    only on an ECDSA signature equal to the holder, no ERC-1271 path; transfer does the same act by a direct call,
    so PQ-19, re-rated from the old LOW to INFORMATIONAL. The refuter agreed. The family''s copy holding value,
    vUSD 0x0fc6c0465c9739d4a42daca22eb3b2cb0eb9937a (same code hash), is listed on the task for the copies tool,
    no row.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkProxying (VSCToken.sol:1017-1018) requires ECDSA.recover == from with no 1271 path; transfer (line 720) moves the caller's own tokens through the same doSend, so the direct act remains."
  claims: "3f6ebaac09661942733194510a4ccb9e9613fb2f18c8d246b7cc16463c5ba9c4"
related: []
---

## What happens

The vZAR token lets a holder move tokens by a direct transfer, or sign a transfer that anyone submits by sending tokens to the token contract. A holder whose account takes real code can no longer sign such transfers; an EIP-7702 delegation keeps working.

## Evidence

- [checkProxying](https://etherscan.io/address/0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [transfer](https://etherscan.io/address/0x0e7f502e5e4fba9c65c59989b68d31e5f5093f50#code) moves the caller's own tokens without a signature.

## Reviewer notes

### Mechanism

A relayer sends tokens to the token contract with data naming from, to, amount, nonce and a proof. tokensReceived (line 942) accepts only the token's own sends, calls checkProxying (line 950), then moves the holder's tokens with operatorSend (line 955); the token is a default operator of every holder (line 479, line 827). checkProxying hashes the transfer, recovers the signer with ECDSA (line 1017) and requires it to equal from (line 1018); the ECDSA library refuses a zero result (line 70). Under EIP-8151 the recovery returns nothing for an account with real code, so its proofs revert; a delegated account still recovers. transfer (line 720) and send move the caller's own tokens with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code, and checkProxying has no such branch.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas; no constant is given.
- Ruled out: an ETH payout: the contract has no payable function and sends no ETH; only tokens move.
- Ruled out: a pause or a setting that closes the signed path: none exists; the owner is 0x...dEaD at the block, so no owner function (lift permission, burn ratio, partner contracts, mint permission) can be called any more.
- Ruled out: use of the signed path: a public Blockscout read of this address's LogProxiedTokens events found none up to the block; the card does not claim the path is unused, since no check here re-runs that read.
- Ruled out: copies: 6 more addresses run this code (the vUSD token at 0x0fc6c0465c9739d4a42daca22eb3b2cb0eb9937a has the same code hash); each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
