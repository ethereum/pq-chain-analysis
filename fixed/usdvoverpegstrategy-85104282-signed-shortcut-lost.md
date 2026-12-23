---
id: usdvoverpegstrategy-85104282-signed-shortcut-lost
format: 2
title: USDVOverPegStrategy holders whose accounts take real code lose permit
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
  address: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  name: USDVOverPegStrategy
  code: verified
  code_url: https://etherscan.io/address/0x8510428264bbe8ca512099425427e8e31bf56b9a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1594b6fd7c346376e51c4cf46525a9c57c5ea916'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 119
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 141
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 143
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be non-zero and equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 145
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  lines:
  - 71
  - 72
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no final ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: name()(string)
  is: USDVOverPegStrategy
  says: the token's name is USDVOverPegStrategy
  for:
  - what
- id: symbol
  call: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: symbol()(string)
  is: aUSDVOverPegStrategy
  says: the token's symbol is aUSDVOverPegStrategy
  for:
  - what
- id: supply
  call: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares are outstanding at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: owner()(address)
  is: '0x1594b6fd7c346376e51c4cf46525a9c57c5ea916'
  says: the owner is this address
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x1594b6fd7c346376e51c4cf46525a9c57c5ea916'
  is: empty
  says: the owner account holds no code
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x1594b6fd7c346376e51c4cf46525a9c57c5ea916'
  min: 1
  says: the owner key has sent transactions
  for:
  - notes
- id: mint-auth
  source: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  file: srcBuild/strategies/USDVOverPegStrategy.sol
  line: 95
  has: function mint(uint256 amount) external requiresAuth override returns (uint256) {
  says: mint is restricted to authorized callers
  for:
  - evidence-3
  - what
- id: mint-body
  source: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  file: srcBuild/strategies/USDVOverPegStrategy.sol
  line: 96
  has: _mint(msg.sender, amount.fdiv(_exchangeRate(), BASE_UNIT));
  says: mint credits the shares to its caller
  for:
  - evidence-3
  - what
- id: requires-auth
  source: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  file: '@rari-capital/solmate/src/auth/Auth.sol'
  line: 25
  has: require(isAuthorized(msg.sender, msg.sig), "UNAUTHORIZED");
  says: requiresAuth asks isAuthorized for the caller
  for:
  - evidence-3
  - what
- id: authorized-owner
  source: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  file: '@rari-capital/solmate/src/auth/Auth.sol'
  line: 35
  has: return (address(auth) != address(0) && auth.canCall(user, address(this), functionSig)) || user == owner;
  says: isAuthorized accepts the owner when the authority refuses
  for:
  - evidence-3
  - what
- id: authority-cancall
  call: '0xcbb46b017e8d785c107e97c56135894b3ead599c'
  fn: canCall(address,address,bytes4)(bool)
  args:
  - '0x1594b6fd7c346376e51c4cf46525a9c57c5ea916'
  - '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  - '0xa0712d68'
  is: false
  says: the authority contract answers false for the owner's mint call without reverting
  for:
  - evidence-3
  - what
- id: eip1967
  storage: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: no proxy, no upgrade target'
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0x8510428264bbe8ca512099425427e8e31bf56b9a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall function
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-85104282, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDVOverPegStrategy: permit recovers with ecrecover and requires the signer to equal the holder
    (solmate ERC20 141-145), while approve sets the caller''s allowance directly (71-72). No ERC-1271 selector;
    supply is 0 at the block, while owner is a codeless EOA and mint is open to the owner branch. Re-rated LOW to
    INFORMATIONAL (PQ-19): only permit stops when a holder''s account takes real code; approve remains. Refuter
    agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: USDVOverPegStrategy uses solmate ERC-20 permit with ecrecover compared to the holder; approve sets the caller's allowance directly; no ERC-1271 selector is present and supply is zero at the block while mint remains open to the owner."
  claims: "9f69c1be02457798db5784c1bebf5cad1311a32d6a1d63a287a07812844a01d5"
related: []
---

## What happens

The USDVOverPegStrategy token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No shares exist at the block; mint is open to the owner, an account without code.

## Evidence

- [permit](https://etherscan.io/address/0x8510428264bbe8ca512099425427e8e31bf56b9a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8510428264bbe8ca512099425427e8e31bf56b9a#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x8510428264bbe8ca512099425427e8e31bf56b9a#readContract) has no supply at the block; its owner holds no code and can call mint.

## Reviewer notes

### Mechanism

USDVOverPegStrategy is a solmate ERC20. Its permit (ERC20.sol, line 119) builds the EIP-712 digest and calls ecrecover on line 141; line 143 requires the recovered address to be non-zero and equal the holder before line 145 sets the allowance. approve (line 71) sets allowance[msg.sender][spender] directly on line 72. Nothing in the source asks the holder's account: neither isValidSignature selector is in the runtime code. Under EIP-8151 the precompile returns no address for an account with real code, so permit reverts with INVALID_SIGNER for such a holder; an EIP-7702 delegation still recovers. At block 26,438,999 totalSupply is 0, so no holder exists today. mint (USDVOverPegStrategy.sol, line 95) is requiresAuth; requiresAuth (Auth.sol, line 25) calls isAuthorized, which accepts user == owner (line 35); owner() is an EOA with no code and 131 transactions, and authority.canCall(owner, this, mint selector) returns false, so the owner branch applies and shares can be minted again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: permit has no such branch and neither isValidSignature selector is in the runtime code.
- Ruled out: another signed function left out of this card: the only ecrecover in the verified source is permit's (ERC20.sol, line 141).
- Ruled out: a failure with nobody migrating: ecrecover is Solidity's builtin and forwards all remaining gas, so no fixed gas amount sits under the new recovery price.
- Ruled out: a signature another party already holds and the contract checks later: permit sets the holder's own allowance in the same call; nothing is owed to another party.
- Ruled out: the signed path closed for good: totalSupply is 0, but mint is requiresAuth and the owner is an EOA without code that has sent transactions, so the owner can mint shares again.
- Ruled out: unused implementation code: this address is the token itself, not a proxy; the EIP-1967 slots are empty and the dossier reads one copy with no dependents.
- Ruled out: a missing direct path: approve (ERC20.sol, line 71) sets allowance[msg.sender][spender] without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
