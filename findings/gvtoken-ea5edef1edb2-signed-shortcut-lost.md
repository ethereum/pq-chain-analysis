---
id: gvtoken-ea5edef1edb2-signed-shortcut-lost
format: 2
title: gvEASE holders lose the signed delegation once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550'
  name: GvToken
  project: ease
  code: verified
  code_url: https://etherscan.io/address/0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03#code
  proxy_of: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  copies: 1
  upgradeable: 'yes'
  admin: '0xea5edef1401e8c312c797c27a9842e03eb0e557a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell gvEASE holders that delegateBySig stops once their account takes real code; a direct delegate call
  keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550'
  fn: symbol()(string)
  is: gvEase
  says: the proxy's token symbol is gvEase
  for:
  - what
- id: supply
  call: '0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550'
  fn: totalSupply()(uint256)
  is: 43177960549313428738517091
  says: the proxy has a gvEASE supply at the block
  for:
  - evidence-3
- id: owner
  call: '0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550'
  fn: owner()(address)
  is: '0xEA5edEf1401e8C312c797c27a9842e03Eb0e557a'
  says: the owner that can upgrade the proxy's implementation
  for:
  - notes
- id: ease-balance
  call: '0xea5edef1287afdf9eb8a46f9773abfc10820c61c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550'
  is: 105951522611522879012063544
  says: the proxy holds 105,951,522.61 EASE at the block
  for:
  - evidence-3
  - what
- id: total-deposited
  call: '0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550'
  fn: totalDeposited()(uint256)
  is: 85885722415898132954929534
  says: 85,885,722.42 EASE is recorded as deposited at the block
  for:
  - what
- id: bysig-fn
  selector: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation exposes the signed delegation entry point
  for:
  - what
- id: bysig-body
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  line: 325
  has: function delegateBySig(
  says: delegateBySig is defined in GvToken
  for:
  - evidence-1
  - what
- id: bysig-recover
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  line: 350
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-zero
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  lines:
  - 351
  - 354
  has: signatory != address(0)
  says: a zero recovery is refused, as a real-code account returns under EIP-8151
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  lines:
  - 355
  - 362
  has: nonce == nonces[signatory]++
  says: the signed delegation needs the signer's next nonce and an unexpired deadline
  for:
  - notes
- id: bysig-acts
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  line: 363
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's own
  for:
  - what
- id: delegate-fn
  selector: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  fn: delegate(address)
  says: the implementation exposes a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/Delegable.sol
  lines:
  - 72
  - 74
  has: return _delegate(msg.sender, delegatee);
  says: delegate hands the caller's own votes to the delegatee without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-act
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/Delegable.sol
  lines:
  - 155
  - 172
  has: function _delegate(address delegator, address delegatee) internal {
  says: _delegate records the delegate and moves the delegator's votes
  for:
  - notes
- id: no-1271
  bytecode: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no final ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: deposit-path
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  lines:
  - 539
  - 556
  has: stakingToken.safeTransferFrom(from, address(this), amount);
  says: deposits pull EASE from the depositor into this contract
  for:
  - notes
- id: permit-forward
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  lines:
  - 544
  - 554
  has: stakingToken.permit(
  says: the optional deposit permit is checked by the staking token, not here
  for:
  - notes
- id: team-name
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  line: 135
  has: metadata = MetaData("Growing Vote Ease", "gvEase", 18);
  says: the token is Growing Vote Ease, the gvEASE vote token
  for:
  - project
- id: team-dao
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  line: 159
  has: as promised by EASE DAO when token migration from ARMOR to EASE
  says: the verified source names the EASE DAO as the team
  for:
  - project
- id: name
  call: '0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550'
  fn: name()(string)
  is: Growing Vote Ease
  says: the proxy's token name is Growing Vote Ease
  for:
  - notes
- id: staking-token
  call: '0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550'
  fn: stakingToken()(address)
  is: '0xea5edef1287afdf9eb8a46f9773abfc10820c61c'
  says: the staking token the proxy pulls is EASE
  for:
  - notes
- id: upgrade-auth
  source: '0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03'
  file: contracts/core/GvToken.sol
  line: 458
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can authorise an upgrade of the implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ea5edef1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: gvEASE proxy at 0xea5edef1: delegateBySig recovers the signer with ecrecover (GvToken.sol 350),
    requires it non-zero (351-354), checks nonce and expiry (355-362), and delegates the signer''s votes; delegate
    acts from msg.sender (Delegable.sol 72-74). No ERC-1271 selector; supply is 43,177,960.55 gvEASE and the proxy
    holds 105,951,522.61 EASE. Re-rated LOW to INFORMATIONAL (PQ-19): only signed delegation stops when a holder''s
    account takes real code; direct delegate remains. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: The initialized gvEASE proxy runs GvToken; delegateBySig recovers with ecrecover and refuses a zero signer, while delegate acts directly; no ERC-1271 selector is present and the token has supply and holds EASE."
  claims: "83ecdce00b830cbc6aafeb881cb06e8c2c15c6a5efa1c67c897c75301cde556f"
related: []
---

## What happens

gvEASE holders delegate votes by ECDSA signature (delegateBySig) or direct call (delegate). A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. The direct call stays open; the token holds 105,951,522.61 EASE, 85,885,722.42 EASE deposited.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03#code) recovers the signer with ecrecover and refuses a zero recovery; neither ERC-1271 selector is in the code.
- [delegate](https://etherscan.io/address/0x871d2c5678b0866bfac567ff8bdc71c8d4e57a03#code) hands the caller's own votes to a delegatee with no signature, so the same act stays open.
- [The token](https://etherscan.io/address/0xea5edef1edb2f47b9637c029a6ac3b80a7ae1550#code) holds 105,951,522.61 EASE and has 43,177,960.55 gvEASE outstanding at the block.

## Reviewer notes

### Mechanism

delegateBySig (GvToken.sol, line 325) builds the EIP-712 digest of (delegatee, nonce, expiry), recovers the signatory with ecrecover (line 350), requires it non-zero (lines 351-354), the signer's next nonce (lines 355-358) and an unexpired deadline (lines 359-362), then delegates the signatory's votes (line 363; _delegate in Delegable.sol, lines 155-172). delegate (Delegable.sol, lines 72-74) does the same act from msg.sender with no signature. ecrecover is called from Solidity with all remaining gas; the dossier lists no replay and no fixed gas. Under EIP-8151 a recovery for an account with real code returns nothing, so signatory is zero and delegateBySig reverts; an EIP-7702 delegation still recovers. The source's only recovery is line 350; neither isValidSignature selector is in the runtime code. The proxy is initialized (name Growing Vote Ease, symbol gvEase, supply 43,177,960.55 gvEASE) and holds 105,951,522.61 EASE; its owner 0xEA5edEf1401e8C312c797c27a9842e03Eb0e557a can upgrade the implementation. The deposit functions take an optional EASE permit (lines 539-556), verified by the staking token's contract, not here; a direct approve and deposit stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for signers with real code: the source's only recovery is line 350, and neither isValidSignature selector is in the runtime code.
- Ruled out: not-affected because the address is not in use: the proxy is initialized with name Growing Vote Ease, has 43,177,960.55 gvEASE outstanding and holds 105,951,522.61 EASE, and delegateBySig needs no owner action.
- Ruled out: a gas amount fixed in the code: ecrecover is called from Solidity with all remaining gas, and the dossier lists no replay, so nothing fails here with nobody migrating.
- Ruled out: a signature another party already holds and the contract re-checks later (the rated root issue): the delegation is executed in the same call that recovers it, so this stays a notice.
- Ruled out: the deposit's optional permit (lines 539-556): checked by the staking token's contract, not here, and a direct approve with an empty permit keeps the deposit open.
- Ruled out: a stored signer key: none; delegateBySig trusts only the recovered signer's own signature, and the owner functions change settings, not this path.
- Ruled out: other copies or proxies running this code: the row's dossier lists no copies (copies 1) and no other proxy; the card covers this address alone.
- Ruled out: what the address holds: the tool's $0 read covers priced tokens only; the EASE balance is read by a call check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
