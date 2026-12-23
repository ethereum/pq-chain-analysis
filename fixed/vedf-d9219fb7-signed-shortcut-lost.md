---
id: vedf-d9219fb7-signed-shortcut-lost
format: 2
title: veDF signed permit and delegation stop once a holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder's account takes real code; the signed paths stop for it and the direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  name: veDF
  project: dforce
  code: verified
  code_url: https://etherscan.io/address/0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xde6d6f23aabbdc9469c8907ece7c379f98e4cb75'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell veDF holders to set allowances and delegates with approve and delegate once their account takes real
  code.
evidence_level: source
checks:
- id: permit
  source: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  file: ERC20Permit.sol
  lines:
  - 65
  - 69
  has: _recoveredAddress != address(0) && _recoveredAddress == _owner
  says: permit accepts a signature only when the recovered signer is the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  file: GovernanceToken.sol
  line: 84
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  file: GovernanceToken.sol
  lines:
  - 155
  - 156
  has: address signatory = ecrecover(digest, v, r, s); require(signatory != address(0)
  says: the signed delegation recovers the signer with ECDSA and rejects only the zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  file: GovernanceToken.sol
  lines:
  - 138
  - 140
  has: return _delegate(msg.sender, delegatee);
  says: a holder sets its own voting delegate by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  file: GovernanceToken.sol
  line: 8
  has: string public constant name = "dForce Vote Escrow Token";
  says: the token's name in the verified source names dForce
  for:
  - project
  - what
- id: supply
  call: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  fn: totalSupply()(uint96)
  is: 0
  says: no veDF is outstanding at the block
  for:
  - what
- id: minters
  call: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  fn: getMinters()(address[])
  is: []
  says: the minter list is empty at the block
  for:
  - what
- id: owner
  call: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  fn: owner()(address)
  is: '0xde6d6f23aabbdc9469c8907ece7c379f98e4cb75'
  says: the owner that could add a minter is set at the block
  for:
  - notes
- id: addminter
  source: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  file: veDF.sol
  lines:
  - 136
  - 141
  has: function _addMinter(address _minter) external onlyOwner {
  says: only the owner can add a minter, which could restart minting
  for:
  - notes
- id: stakeddf
  storage: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  slot: '0x6e'
  is: '0x00000000000000000000000041602ccf9b1f63ea1d0ab0f0a1d2f4fd0da53f60'
  says: the stored staked-token address, with totalSupply 0 in the same slot
  for:
  - notes
- id: sdfsym
  call: '0x41602ccf9b1f63ea1d0ab0f0a1d2f4fd0da53f60'
  fn: symbol()(string)
  is: sDF
  says: the stored token reports the symbol sDF
  for:
  - notes
- id: sdfbal
  call: '0x41602ccf9b1f63ea1d0ab0f0a1d2f4fd0da53f60'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  is: 0
  says: the contract holds none of the staked token
  for:
  - notes
- id: domain
  storage: '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  slot: '0x6c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: permit's domain-separator slot reads 0 at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd'
  is: 0
  says: the contract holds no ether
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
- who: r-d9219fb7-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: dForce''s veDF vote-escrow token: permit and delegateBySig recover the signer with plain ecrecover
    and reject only a mismatch or the zero address, so a holder whose account takes real code loses both signed
    paths while approve and delegate still work (verified source; the runtime code has no ERC-1271 selector). PQ-19
    INFORMATIONAL, impact liveness: at the block no veDF is outstanding, the minter list is empty, and the contract
    holds no ether and no staked DF, so nothing breaks until the owner adds a minter and a holder then migrates
    unprepared; the path is not closed because onlyOwner can add a minter, and the zero DOMAIN_SEPARATOR is disclosed.
    Action: set allowances and delegates by direct call before moving the account to code. No corrections: author
    and both refuters agreed unchanged (both re-read the dormant state); verify accepted.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: permit requires the ecrecover-recovered signer to equal the named owner (permit), delegateBySig recovers the signatory and rejects only the zero address (delegatebysig), while approve and delegate set the same things by direct call with no signature (approve, delegate); these are the code's only two recoveries. The dormant state holds at the block: totalSupply 0 (supply), empty minter list (minters), no ether and no staked DF (eth, sdfbal), and the owner that could restart minting is set (owner, addminter), so the path is not closed and the notice's live framing is right. The zero DOMAIN_SEPARATOR is disclosed by the domain check. Project dforce is named by the verified source constant. INFORMATIONAL PQ-19 with impact liveness fits: nothing breaks by itself; only a holder that migrates unprepared loses the signed shortcuts."
  claims: "cb89267050ec283a62c481e9d02e30b45bfa47345cdab17bb4f03071fca6464b"
related: []
---

## What happens

veDF, dForce's vote-escrow token, lets a holder set an allowance or voting delegate by ECDSA signature or by direct call. An account that takes real code loses the signed paths (an EIP-7702 delegation keeps them); direct calls still work. No veDF is outstanding and no minter is set at the block.

## Evidence

- [permit](https://etherscan.io/address/0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd#code) accepts only a signature whose recovered signer is the named owner; approve sets the caller's allowance with no signature.
- [delegateBySig](https://etherscan.io/address/0xd9219fb7dde716b4e50d6468a84e33a1c31fc4cd#code) sets the signing account's delegate from an ECDSA signature; delegate does the same for its caller.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 35-72) builds the EIP-2612 digest and requires the address recovered with ecrecover to equal the named owner (lines 65-69), then sets that owner's allowance. approve (GovernanceToken.sol, lines 76-88) sets the caller's allowance with no signature. delegateBySig (GovernanceToken.sol, lines 151-160) recovers the signatory with ecrecover, rejects only the zero address and then delegates that signatory's votes; delegate (lines 138-140) does the same for its caller. These are the code's only two ecrecover calls. Under the studied change ecrecover returns nothing for an account holding real code, so both signed paths revert for a holder whose account has real code, while an account holding an EIP-7702 delegation still recovers. At block 26,438,999 totalSupply is 0, getMinters returns an empty list, the owner slot holds 0xde6d6f23aabbdc9469c8907ece7c379f98e4cb75, and the contract holds no ether and none of its staked DF token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither permit nor delegateBySig asks the signer's contract; permit compares the raw recovery with the named owner and delegateBySig only rejects the zero address.
- Ruled out: a fixed gas amount at the precompile: both recoveries are Solidity's ecrecover builtin, which forwards all but a 64th of the gas, and the study's tables list no replay for this address.
- Ruled out: a signature another party already holds and the contract rechecks: permit and delegateBySig check the signature inside the call that acts on it.
- Ruled out: an unused implementation or retired copy: the token is initialized (its owner and its staked-token address are set at the block) and the study's tables list no other address running this code.
- Ruled out: a path closed for good: the owner could add a minter, so minting could restart; the contract is dormant at the block, not retired.
- Ruled out: a mis-set signing domain: permit's DOMAIN_SEPARATOR is never assigned in the source and its slot reads 0 at the block, which changes no comparison the signed paths make.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
