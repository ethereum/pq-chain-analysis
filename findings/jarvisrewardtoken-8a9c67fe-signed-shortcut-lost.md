---
id: jarvisrewardtoken-8a9c67fe-signed-shortcut-lost
format: 2
title: JRT permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders whose accounts take real code stop; approve still works and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  name: JarvisRewardToken
  code: verified
  code_url: https://etherscan.io/address/0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d#code
  proxy_of: '0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d'
  copies: 2
  family: 7ac0edbaccf98bae60f85136756f8752
  upgradeable: 'yes'
  admin: '0x931e8b8c9a978294bf5e9ea6153b9217c57f17a3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 314
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d'
  says: the proxy's implementation slot names the code that runs here, 0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d
  for:
  - proxy_of
  - what
- id: admin-slot
  storage: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x931e8b8c9a978294bf5e9ea6153b9217c57f17a3'
  says: the proxy's admin slot names 0x931e8b8c9a978294bf5e9ea6153b9217c57f17a3, which can replace the implementation
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  source: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  file: AdminUpgradeabilityProxy.sol
  line: 424
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy lets its admin replace the implementation with upgradeTo
  for:
  - upgradeable
  - what
- id: permit-recover
  source: '0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d'
  file: JarvisRewardToken.sol
  line: 733
  has: require(holder == ecrecover(digest, v, r, s), 'Jrt/invalid-permit');
  says: permit recovers the signer with ecrecover and requires it to be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d'
  file: JarvisRewardToken.sol
  lines:
  - 736
  - 738
  has: _allowed[holder][spender] = wad;
  says: permit sets the holder's own allowance to the spender, with no other effect
  for:
  - evidence-1
  - whose
- id: approve-gate
  source: '0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d'
  file: JarvisRewardToken.sol
  lines:
  - 573
  - 578
  has: function approve(address spender, uint256 value) public whenNotPaused returns (bool)
  says: the token's public approve is the pausable override, gated on whenNotPaused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-write
  source: '0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d'
  file: JarvisRewardToken.sol
  line: 235
  has: _allowed[msg.sender][spender] = value;
  says: approve writes the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - what
- id: not-paused
  call: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  fn: paused()(bool)
  is: false
  says: the token is not paused, so a direct approve call is open at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
- id: contract-name
  source: '0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d'
  file: JarvisRewardToken.sol
  line: 754
  has: contract JarvisRewardToken is
  says: the verified source names the code JarvisRewardToken
  for:
  - name
- id: name-call
  call: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  fn: name()(string)
  is: Jarvis Reward Token
  says: the token answers with its name through the proxy
  for:
  - name
  - what
- id: symbol-call
  call: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  fn: symbol()(string)
  is: JRT
  says: the token's symbol is JRT
  for:
  - what
- id: permit-live
  call: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xfc5c549dc834e5e33d4c74a6f685919085d9ab3a1f7e56276208bd90988c42d8'
  says: the permit domain separator is set, so permit is usable at the block
  for:
  - notes
- id: permit-typehash
  call: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0xea2aa0a1be11a07ed86d755c93467f4f82362b452371d1ba94d1715123511acb'
  says: the permit type hash is the one for the permit field list in the source
  for:
  - notes
- id: supply
  call: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  fn: totalSupply()(uint256)
  is: '565000000000000000000000000'
  says: the token has a supply, so this address is in use as the token
  for:
  - notes
- id: self-balance
  call: '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a9c67fee641579deba04928c4bc45f66e26343a'
  is: '12043362767785691550794'
  says: the token holds some of its own units, so this address is not empty of assets
  for:
  - notes
- id: transfer-balance
  source: '0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d'
  file: JarvisRewardToken.sol
  line: 318
  has: _balances[from] = _balances[from].sub(value);
  says: the units a spender moves come out of the holder's own balance
  for:
  - whose
- id: admin-owner
  call: '0x931e8b8c9a978294bf5e9ea6153b9217c57f17a3'
  fn: owner()(address)
  is: '0x0d54aadd7ce2dc10eb9527c6105a3c3f1b463d1b'
  says: the ProxyAdmin contract that administers the proxy has an owner
  for:
  - notes
- id: admin-owner-code
  code: '0x0d54aadd7ce2dc10eb9527c6105a3c3f1b463d1b'
  is: empty
  says: that owner is an account with a key, not another contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a9c67fe, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: JarvisRewardToken (JRT), behind a ZeppelinOS AdminUpgradeabilityProxy at this address: the implementation
    slot names 0xc8eb057f…, the admin is the ProxyAdmin 0x931e8b8c… whose owner is a live EOA key, so it is upgradeable;
    the proxy is not paused. Its DAI-style permit compares ecrecover with the holder and has no ERC-1271 path, so
    a holder whose account takes real code loses the signed approval while approve still does the same act. PQ-19,
    INFORMATIONAL, liveness. A real EIP-712 permit succeeds through the proxy at the block and approve returns true
    for a caller whose address holds code. The contract holds 12,043 of its own JRT (unpriced, so value.usd is 0).
    The scaffold read the proxy''s own name and no proxy facts; the card states proxy_of, upgradeable, admin and
    name with checks. The refuter agreed. The study''s one other address for this code is not judged here.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with ecdsa and must equal the holder, approve sets the caller's allowance, and the proxy, admin, upgrade path and name are each backed by checks that re-ran; a real permit succeeds through the proxy."
  claims: "2231c3e713d80f665fe7d77fa1261e48705d31d949bf0b47b6665a14f135f83d"
related: []
---

## What happens

The JRT token runs behind an upgradeable proxy and lets a holder set a spender's allowance with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d#code) accepts a signature only when the recovered address equals the holder named in the call.
- [approve](https://etherscan.io/address/0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d#code) sets the caller's own allowance with no signature, and the token is not paused.
- [The code](https://etherscan.io/address/0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d#code) has no ERC-1271 check, so a holder whose account has real code is never asked.

## Reviewer notes

### Mechanism

permit (JarvisRewardToken.sol, lines 712-739) rebuilds the EIP-712 digest from DOMAIN_SEPARATOR and PERMIT_TYPEHASH, calls ecrecover at line 733 and requires the answer to equal the holder named in the call. Under EIP-8151 ecrecover returns nothing for a holder whose account holds real code, so that require fails and permit reverts; an account with an EIP-7702 delegation still recovers. The allowance it writes (lines 736-738) is the holder's own. approve is the ERC20Pausable override (lines 573-579, gated on whenNotPaused) that calls ERC20.approve (line 235), which sets the same allowance for msg.sender with no signature, so the act stays open by a direct call; paused() is false at the block. This address is a ZeppelinOS proxy whose implementation slot names 0xc8eb057f5e38f71fe42a9e59d51ac60926ec933d; its ProxyAdmin contract (0x931e8b8c9a978294bf5e9ea6153b9217c57f17a3) is owned by an EOA key that can upgrade it. DOMAIN_SEPARATOR and PERMIT_TYPEHASH are set, so the permit path is live, and no ERC-1271 check exists in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit calls ecrecover directly (line 733) and the code holds no 0x1626ba7e selector.
- Ruled out: a rated issue: ecrecover gets all the gas here (no fixed amount), no other party holds a signature this contract checks in a later call, and the study's replay record lists no transaction of this family, so nothing breaks with nobody migrating.
- Ruled out: a closed path: the token is not paused, DOMAIN_SEPARATOR and PERMIT_TYPEHASH are set (the domain separator equals the one computed for chain 1 and this address, and the type hash the permit string's), and 314 transactions called it in the 90 days to the block.
- Ruled out: an unused address: totalSupply() is 5.65e26 and the token holds some of its own JRT, so this is the live token and not a bare implementation. The study counts one more address running this code; its state is its own and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
