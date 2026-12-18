---
id: resourcebridge-ffb8bdd3-sender-gas-limits
format: 2
title: ResourceBridge withdrawal requests with tight gas limits can fail under EIP-8151
status: candidate
severity: LOW
justification: One signature check per request costs up to 3,100 gas more; the player who sends the request sets
  its gas limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  name: ResourceBridge
  code: verified
  code_url: https://etherscan.io/address/0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb#code
  proxy_of: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x31d97c2fb910232c9b458eff69a9fc1267e39765'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate gas limits for initiateWithdrawal under EIP-8151 wherever they are set, with a margin, before
  activation.
evidence_level: source
checks:
- id: notice
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 14
  has: Bridge contract for depositing and withdrawing Wolf Game resource tokens
  says: the verified source calls it a bridge for Wolf Game resource tokens
  for:
  - what
- id: entry
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 196
  - 202
  has: bytes calldata signature ) external whenNotPaused {
  says: initiateWithdrawal is open to any caller while the bridge is not paused
  for:
  - what
- id: tokenguard
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 210
  has: if (!supportedTokens[tokens[i]]) revert TokenNotSupported();
  says: every token of a request must be on the owner's list
  for:
  - what
- id: nonceguard
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 215
  has: if (usedNonces[nonce]) revert NonceAlreadyUsed();
  says: a nonce is accepted once
  for:
  - notes
- id: expiry
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 216
  has: if (block.timestamp >= expiration) revert SignatureExpired();
  says: a signature is refused from its signed expiration time on
  for:
  - notes
- id: signerguard
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 217
  has: if (signer == address(0)) revert SignerNotSet();
  says: an unset signer stops every request before the recovery
  for:
  - what
- id: caller
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 220
  - 229
  has: WITHDRAWAL_TYPEHASH, msg.sender,
  says: the signed message names the caller as the player, so the player sends the request itself
  for:
  - action
  - justification
- id: recover
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 231
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: initiateWithdrawal recovers the signer of the EIP-712 digest with ECDSA, once per request
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sigcheck
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 232
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: the recovered address must be the stored signer
  for:
  - what
- id: nonceset
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 235
  has: usedNonces[nonce] = true;
  says: the nonce is marked inside the call, undone if the call reverts
  for:
  - notes
- id: claim
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 240
  - 241
  has: '_claims[nonce] = WithdrawalClaim({ player: msg.sender,'
  says: the pending claim is recorded for the caller
  for:
  - what
  - whose
- id: mint
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 300
  has: IGameResource(claim.tokens[i]).mint(claim.player, netAmount);
  says: finalizing a claim mints the tokens to the player who requested it
  for:
  - whose
- id: ecdsa148
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-2
- id: setsigner
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 358
  - 363
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - notes
- id: rmtoken
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 403
  - 407
  has: function removeSupportedToken(address token) external onlyOwner {
  says: the owner can take a token off the list
  for:
  - notes
- id: pause
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 424
  - 426
  has: function pause() external onlyOwner {
  says: the owner can pause the bridge
  for:
  - notes
- id: unpause
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 429
  - 431
  has: function unpause() external onlyOwner {
  says: the owner can lift a pause
  for:
  - notes
- id: upgrade
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 436
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the implementation
  for:
  - notes
- id: fwd
  source: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call with all the gas it may pass on
  for:
  - action
  - evidence-2
  - justification
- id: ecgas
  bytecode: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-2
  - justification
- id: tx
  tx: '0x3e574db1f1d6b18266cce18189200ab0cd6ea33674962db2c434ba9969cc41ae'
  to: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  ok: true
  says: a real initiateWithdrawal sent to this proxy with limit 270,259 used 263,737 gas and succeeded
  for:
  - evidence-1
  - what
- id: signer
  call: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  fn: signer()(address)
  is: '0x621497209057bb725418ebf39a5d738febaa3075'
  says: the stored backend signer at the block
  for:
  - what
- id: sigcode
  code: '0x621497209057bb725418ebf39a5d738febaa3075'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover
  for:
  - what
- id: paused
  call: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: token
  call: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  fn: supportedTokens(address)(bool)
  args:
  - '0xcabcc33d9ff7e24f413d939773d232c0d50dcc7f'
  is: true
  says: a token of the cited request is still on the list at the block
  for:
  - what
- id: owner
  call: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  fn: owner()(address)
  is: '0x31d97c2fb910232c9b458eff69a9fc1267e39765'
  says: the owner who can pause, replace the signer, change the token list and upgrade
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/78597b809ff30dec636687e60885710b3d227972/EIPS/eip-8151.md#L76
  says: EIP-8151 charges 3,100 more for a successful recovery of a cold address
  for:
  - justification
  - what
- id: eip150
  ref: https://github.com/ethereum/EIPs/blob/78597b809ff30dec636687e60885710b3d227972/EIPS/eip-150.md
  says: a call passes on at most 63/64 of the gas left (EIP-150)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ffb8bdd3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: evidence-1 and what-3 (wording, not a refutation): 6,522 spare reads as enough for 3,100 more. Say
    that the proxy''s delegatecall keeps back 1/64 of the gas (about 3,760), leaving about 2,760, so the request
    as sent would be about 300 gas short (my arithmetic from the transaction and receipt; no replay on record).'
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ResourceBridge proxy: initiateWithdrawal recovers the stored backend signer with all remaining gas
    and is open at the block. A real request (0x3e574db1) had a 270,259 gas limit and used 263,737, so 6,522 were
    left, more than the 3,100 a cold recovery adds; the card states the figures as read and does not claim the request
    fails. PQ-18 LOW, a candidate: the row''s dossier lists no replay, and the card asks for the runs that would
    show whether it fails as sent. Fix: senders re-estimate their gas limits. Correction by the reader, before the
    refuter read it: an unmeasured estimate of the gas the proxy keeps back from the delegated call was taken out
    of the notes; the refuter asked for that same figure on the card, which I did not add because no check re-runs
    it. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: initiateWithdrawal recovers with all remaining gas and is stated open; tx 0x3e574db1's figures (270,259 limit, 263,737 used) are stated as read with no failure claimed; candidate, replay asked"
  claims: "03d74855dce64c429a0f0e078e2297c4890348c372b03464c400056703fb8125"
related: [resourcebridge-ffb8bdd3-rotate-signer-before-migrating]
---

## What happens

ResourceBridge records a player's withdrawal of Wolf Game resource tokens once its stored backend signer's ECDSA signature approves it. Requests are open at the block. A real request used 263,737 of its 270,259 gas limit; its signature check costs up to 3,100 more under EIP-8151.

## Evidence

- [A real request](https://etherscan.io/tx/0x3e574db1f1d6b18266cce18189200ab0cd6ea33674962db2c434ba9969cc41ae) had a 270,259 gas limit and used 263,737 gas, 6,522 below its limit.
- [initiateWithdrawal](https://etherscan.io/address/0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb#code) recovers the backend signer with ECDSA, which calls the precompile with all remaining gas; no gas amount is fixed in the code.

## Reviewer notes

### Mechanism

The proxy (OpenZeppelin ERC1967Proxy) delegates every call with gas() to ResourceBridge at 0x19d4ad65 (Proxy.sol line 31). initiateWithdrawal (ResourceBridge.sol lines 196-257) requires not paused (202), each token supported (210), an unused nonce (215), an unexpired signature (216) and a set signer (217). It hashes the caller, tokens, amounts, nonce and expiration as EIP-712 data (220-230), recovers with OpenZeppelin ECDSA.recover (231), whose ecrecover (ECDSA.sol 148) is a STATICCALL to address 1 with all remaining gas, requires the stored signer (232), marks the nonce (235) and stores the claim for the caller (240-248). Tx 0x3e574db1 (block 26,381,363) is a direct initiateWithdrawal of nonce 941 to this proxy, with no access list: limit 270,259, used 263,737, so 6,522 were left, more than the 3,100 a cold recovery adds. A delegatecall passes on at most 63/64 of the gas left (EIP-150), so less than those 6,522 reached the recovery; how much less was not measured. The sender's limit decides. A reverted request leaves its nonce unused and can be sent again until its signature expires. The owner 0x31d97c2f can pause, replace the signer, remove a token and upgrade (358, 403, 424, 436).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a tight limit shown by the receipt alone: 6,522 gas were left, more than the 3,100 one cold recovery adds; the 63/64 share is an estimate, not a measurement; see Questions.
- Ruled out: a gas amount fixed in the code: the proxy delegates with gas() (Proxy.sol line 31) and the recovery STATICCALL to address 1 passes GAS (implementation bytecode).
- Ruled out: the implementation 0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb as the card's address: settled as not affected (never initialized); the cited request was sent to this proxy.
- Ruled out: another signed step in tx 0x3e574db1: a direct call to this proxy; initiateWithdrawal makes no external call but the recovery.
- Ruled out: a closed or dormant path: paused() is false, signer() is set and has no code, and a token of the cited request is supported at the block.
- Ruled out: the backend signer's migration notice (setSigner, line 358): a separate root issue on this address, not folded in.
- Ruled out: a team name: source line 14 names Wolf Game's tokens, not who runs this bridge.

### Questions

- No replay of tx 0x3e574db1f1d6b18266cce18189200ab0cd6ea33674962db2c434ba9969cc41ae is in this row's dossier (the implementation's row lists one, without an eip8151_more_gas run). Please add its today, eip8151 and eip8151_more_gas runs: the receipt alone leaves 6,522 gas, more than one recovery adds, so only the replay shows that it fails as sent and succeeds with more gas, and how much more it used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
