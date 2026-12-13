---
id: rewardethtoken-20bc832c-signed-shortcut-lost
format: 2
title: rETH2 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  name: RewardEthToken
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0x01d34aee72325f1d4a748f13c2169404523ecee0#code
  proxy_of: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3eb0175dcd67d3ab139aa03165e24aa2188a4c22'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell rETH2 holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000001d34aee72325f1d4a748f13c2169404523ecee0'
  says: the proxy runs the code at 0x01d34aee72325f1d4a748f13c2169404523ecee0
  for:
  - what
- id: proxy-code
  code: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  is: contract
  bytes: 2261
  says: the address is a contract with the proxy's 2,261 bytes of code
  for:
  - notes
- id: permit-sel
  selector: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has the permit function
  for:
  - what
- id: permit-def
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 50
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) public virtual override {
  says: permit is a public function with no pause modifier
  for:
  - evidence-1
  - what
- id: permit-guard
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 52
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only time guard on permit is the deadline the signer picks
  for:
  - what
- id: recover
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 67
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 68
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's own allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: '@openzeppelin/contracts-upgradeable/cryptography/ECDSAUpgradeable.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: ecrecover-zero
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: '@openzeppelin/contracts-upgradeable/cryptography/ECDSAUpgradeable.sol'
  line: 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts, so a holder whose account has real code gets no approval
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  has: 1626ba7e
  absent: true
  says: the code that runs has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  has: 20c13b0b
  absent: true
  says: the code that runs has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-def
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: contracts/tokens/ERC20Upgradeable.sol
  line: 124
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a public function with no pause modifier
  for:
  - evidence-2
- id: approve-body
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: contracts/tokens/ERC20Upgradeable.sol
  line: 125
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '1000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a plain address sets its own allowance by calling approve at the block
  for:
  - action
  - evidence-2
  - justification
- id: pause-scope
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: contracts/tokens/RewardEthToken.sol
  line: 158
  has: function _transfer(address sender, address recipient, uint256 amount) internal override whenNotPaused {
  says: the pause guards transfers only, never permit or approve
  for:
  - what
- id: paused
  call: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  fn: totalSupply()(uint256)
  is: '401819671978381782320'
  says: 401.8 rETH2 is in supply at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  fn: symbol()(string)
  is: rETH2
  says: the token at this address is rETH2
  for:
  - what
- id: name
  call: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  fn: name()(string)
  is: StakeWise Reward ETH2
  says: the token's name is StakeWise Reward ETH2
  for:
  - project
- id: domain
  call: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x19590e845458066b8119bcb94d5875f2d80e466302992f0c26e3e1e06f3c4d1a'
  says: the token's EIP-712 domain is set, so permit is initialized
  for:
  - what
- id: permit-call
  call: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xed1de25164ca2d72e0a529a53229b5de60d43172'
  - '0x00000000000000000000000000000000000A11ce'
  - '1000000000000000000'
  - '99999999999'
  - 27
  - '0x3b5e3d0029a099f202ead2353b0369c2efa01fc07314a96913fcf910cea40e81'
  - '0x2686a8ec11da9eddf74d743ce00c1c245c7089ea1ac1565878d2bca5012962bc'
  is: 0x
  says: a permit signed by an account with no code executes through the proxy at the block
  for:
  - evidence-3
- id: signer-nocode
  code: '0xed1de25164ca2d72e0a529a53229b5de60d43172'
  is: empty
  says: the account that signed the permit has no code at the block
  for:
  - evidence-3
- id: last-update
  call: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  fn: lastUpdateBlockNumber()(uint256)
  is: '23467882'
  says: reward updates last ran at block 23,467,882
  for:
  - notes
- id: distributor
  call: '0x20bc832ca081b91433ff6c17f85701b6e92486c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '30568693662941526088'
  says: the merkle distributor's own reward balance is 30.6 rETH2
  for:
  - notes
- id: team
  source: '0x01d34aee72325f1d4a748f13c2169404523ecee0'
  file: contracts/tokens/RewardEthToken.sol
  line: 72
  has: Address of the StakeWise V3 vault
  says: 'the verified source names the team: StakeWise'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-20bc832c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The live rETH2 token proxy 0x20bc832c (EIP-1967 implementation slot points at 0x01d34aee at the block;
    the implementation itself was removed as never initialized). Through the proxy: name StakeWise Reward ETH2,
    symbol rETH2, totalSupply 401.8, paused() false, and it holds no ETH and none of its own token. Its permit recovers
    with ecrecover (all gas, no fixed amount) and requires signer == owner; neither ERC-1271 selector is in the
    implementation''s code or the proxy''s; approve sets the caller''s own allowance. A holder whose account takes
    real code loses the permit and keeps approve. PQ-19, INFORMATIONAL, liveness. The permit is live: a permit signed
    by a fresh key over the token''s own domain separator executes through the proxy at the block. project StakeWise
    from RewardEthToken.sol line 72; whose left empty because the proxy holds nothing. Reward updates stopped at
    block 23,467,882 (Reviewer notes only): permit and approve do not read them, so the card does not call the token
    dormant. The refuter agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy's permit recovers with ecrecover and requires signer == owner, neither ERC-1271 selector is present, approve works directly, and the path is live: paused false, 401.8 supply, and a fresh permit executes at the block."
  claims: "6c2119e0e3870d73db7c455339ccb52a36f99fb8165154d532bd5042448168ca"
related: []
---

## What happens

The rETH2 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is not paused and 401.8 rETH2 is in supply.

## Evidence

- [permit](https://etherscan.io/address/0x01d34aee72325f1d4a748f13c2169404523ecee0#code) recovers the signer with ECDSA and requires it to equal the holder; nothing asks the holder's account.
- [approve](https://etherscan.io/address/0x01d34aee72325f1d4a748f13c2169404523ecee0#code) sets the caller's own allowance with no signature, so that way stays open.
- [rETH2](https://etherscan.io/address/0x20bc832ca081b91433ff6c17f85701b6e92486c5#code) is not paused, has 401.8 rETH2 in supply, and a permit signed by an account with no code executes here.

## Reviewer notes

### Mechanism

The proxy 0x20bc832ca081b91433ff6c17f85701b6e92486c5 delegates every call to RewardEthToken at 0x01d34aee72325f1d4a748f13c2169404523ecee0 (EIP-1967 slot). permit (ERC20PermitUpgradeable.sol, lines 50-72) checks only the deadline the signer picks (line 52), builds the EIP-712 digest from the holder's nonce (54-65), recovers the signer with ECDSAUpgradeable.recover (line 67), requires it to equal the holder (line 68), bumps the nonce (70) and sets the holder's allowance (71). ECDSAUpgradeable.recover calls the ecrecover precompile (ECDSAUpgradeable.sol line 67) and reverts on a zero result (line 68), so under EIP-8151 a holder whose account has real code gets a revert; an EIP-7702 delegation still recovers. The direct path is ERC20Upgradeable.approve (lines 124-126): it sets msg.sender's own allowance with no signature. The pause guards only _transfer (RewardEthToken.sol line 158), never permit or approve; paused() is false. The path is live: a permit signed by a key with no code over the token's own domain separator executes through the proxy at the block, and approve from a plain address returns true. Reward updates last ran at block 23,467,882 and permit does not read them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-check path for holders with real code: permit has no such branch (ERC20PermitUpgradeable.sol 50-72) and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: ECDSAUpgradeable.recover calls the ecrecover builtin with no gas amount fixed, so nothing fails with nobody migrating, and the dossier holds no replay of this address.
- Ruled out: a closed or dormant signed path: paused() is false and the pause guards only transfers (RewardEthToken.sol line 158); permit has no flag, window, cap or role check.
- Ruled out: an override of permit or approve in RewardEthToken: it defines only the reward, fee, migrate and claim functions, so ERC20PermitUpgradeable.permit and ERC20Upgradeable.approve are the most derived.
- Ruled out: an address not in use: the proxy answers name, symbol and totalSupply and a permit executes through it; the implementation 0x01d34aee is the code it delegates to, and the dossier records no other copy (copies: 1).
- Ruled out: a signature another party holds and this contract checks later: permit is used in the call that carries it and nothing stores it.
- Ruled out: another signed function left out: the implementation's source calls the ECDSA library only in permit (ERC20PermitUpgradeable.sol line 67).
- Ruled out: a token nobody holds: 401.8 rETH2 is in supply and the merkle distributor's balance is 30.6 of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
