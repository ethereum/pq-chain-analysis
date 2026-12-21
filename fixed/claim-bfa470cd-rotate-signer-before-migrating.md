---
id: claim-bfa470cd-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the Claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: caller
  source: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  file: Claim.sol
  line: 3079
  has: require(msg.sender == user, "Not the claimant");
  says: only the user named in the claim can submit it
  for:
  - what
- id: recover
  source: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  file: Claim.sol
  line: 3088
  has: address recoveredAddress = ECDSA.recover(messageHash, signature);
  says: the claim's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  file: Claim.sol
  line: 3089
  has: require(recoveredAddress == signer, "Invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  file: Claim.sol
  lines:
  - 3093
  - 3097
  has: require(token.transfer(user, amount), "Token transfer failed");
  says: a valid claim pays the token from the contract's balance, with a lock or by transfer
  for:
  - evidence-1
  - what
- id: zero
  source: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  file: Claim.sol
  lines:
  - 365
  - 368
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  file: Claim.sol
  lines:
  - 389
  - 390
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - justification
  - what
- id: rotate
  source: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  file: Claim.sol
  lines:
  - 3123
  - 3127
  has: signer = newSigner;
  says: setSigner, owner-only, replaces the stored signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: only-owner
  source: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  file: Claim.sol
  lines:
  - 177
  - 181
  has: if (owner() != _msgSender()) {
  says: owner-only functions check the caller, not a signature
  for:
  - action
  - evidence-2
  - justification
- id: ctor
  source: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  file: Claim.sol
  lines:
  - 3064
  - 3067
  has: signer = msg.sender;
  says: the constructor makes the deployer both owner and signer
  for:
  - evidence-3
- id: signer
  call: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  fn: signer()(address)
  is: '0xa32EDBfea3F4D8749e463Ab0EC70d635c28198Fc'
  says: the stored signer
  for:
  - action
  - evidence-3
  - justification
- id: signer-code
  code: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  is: empty
  says: the signer's account has no code
  for:
  - action
  - justification
- id: owner
  call: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  fn: owner()(address)
  is: '0xa32EDBfea3F4D8749e463Ab0EC70d635c28198Fc'
  says: the owner, the same account as the signer
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
- id: owner-code
  code: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  min: 98
  says: the owner account has sent transactions
  for:
  - notes
- id: token
  call: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  fn: token()(address)
  is: '0xC821Ad2F9Deab857A210Db68079D8096031F5342'
  says: the token the contract pays
  for:
  - what
- id: token-symbol
  call: '0xc821ad2f9deab857a210db68079d8096031f5342'
  fn: symbol()(string)
  is: LT
  says: the paid token's symbol is LT
  for:
  - what
- id: lt-balance
  call: '0xc821ad2f9deab857a210db68079d8096031f5342'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  is: 0
  says: the contract holds no LT
  for:
  - what
- id: owner-lt
  call: '0xc821ad2f9deab857a210db68079d8096031f5342'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa32edbfea3f4d8749e463ab0ec70d635c28198fc'
  is: '5099769900000000000000000000'
  says: the owner holds LT it could send to the contract
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: deploy-tx
  tx: '0x3a83c0524f0ced844d69298f140d9c1915cfa7f7160e2dc6741a1932288b30c5'
  ok: true
  says: the deployment transaction by 0xa32e...98fc succeeded
  for:
  - evidence-3
- id: before
  code: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  is: empty
  at: 22644908
  says: no code at block 22,644,908
  for:
  - evidence-3
- id: deployed
  code: '0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7'
  is: contract
  at: 22644909
  says: code from block 22,644,909
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bfa470cd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Claim 0xbfa470cd (verified, not a proxy, deployed block 22,644,909). claim() recovers an ECDSA
    signature over user, amount, questionId, deadline, nonce, lockPeriod, requires it to equal the stored signer,
    then pays LT (0xc821...5342) by transfer or transferWithLock. A zero recovery reverts with ECDSAInvalidSignature,
    so every claim fails if the signer''s account takes real code. setSigner (onlyOwner) replaces the signer; owner
    and signer are the same codeless deployer account 0xa32e...98fc, and onlyOwner checks msg.sender, so that account
    can rotate the key before or after it migrates. At block 26,438,999 the contract holds no ETH and no LT, so
    it is dormant: nothing pays until LT is sent to it. The owner holds LT. Rated INFORMATIONAL as a dormant migration
    notice (rotate-signer-before-migrating, PQ-17), impact liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Claim.sol confirms stored-signer ECDSA claims and owner rotation; pinned reads confirm the code-free signer and unfunded state, and brief.md lists no duplicate."
  claims: "8a09efbbbf6d5a8c29f1d9e43404e2f9178d6eff30570cf5caf6068053dd9d2b"
related: []
---

## What happens

This contract pays its LT token to a user who calls claim with a reward signed by one stored signer key. It holds no ETH and no LT, so no claim pays until it is funded. If the signer's account takes real code, every claim is refused; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7#code) recovers the signature with ECDSA and pays LT only if it matches the stored signer.
- [setSigner](https://etherscan.io/address/0xbfa470cd6aa5dfaf0dc4ad80f44f151731954ee7#code) lets the owner, an account without code, install a new signer key.
- [Deployment](https://etherscan.io/tx/0x3a83c0524f0ced844d69298f140d9c1915cfa7f7160e2dc6741a1932288b30c5) at block 22,644,909 made the deployer both owner and signer; both are still that account.

## Reviewer notes

### Mechanism

claim(user, amount, questionId, deadline, nonce, lockPeriod, signature) requires the deadline not passed, msg.sender == user and an unused nonce. It hashes the fields as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal the stored signer. It then marks the nonce used and pays LT from its own balance, through transferWithLock when lockPeriod is above zero, else transfer. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; ECDSA.recover turns a zero recovery into the ECDSAInvalidSignature revert, so every claim reverts. setSigner (onlyOwner, non-zero) replaces the signer. The constructor set both owner and signer to the deployer 0xa32e...98fc, and both still are at the block. onlyOwner checks msg.sender, so that account can still call setSigner after it takes real code. The contract holds no ETH and no LT at the block, so no claim can pay until LT is sent to it; the owner holds LT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim has none (lines 3084-3089).
- Ruled out: a direct path paying the same user: recoverTokens and recoverAllTokens pay only the owner (lines 3109-3120).
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the code is verified as Claim.
- Ruled out: a failure under EIP-8151 with nobody migrating: the code passes all gas to the precompile through OpenZeppelin ECDSA, with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
