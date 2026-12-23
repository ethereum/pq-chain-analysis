---
id: lazy-fed979ed-fixed-signer
format: 2
title: Buyers' mints stop if the fixed minter account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed minter's account takes real code; buyers submit its signatures and cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  name: Lazy
  code: verified
  code_url: https://etherscan.io/address/0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf08e0469565d481d4193de46d5f98b7c6463fc3d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the minter key's account free of real code, or deploy a new contract with a new minter before it takes
  real code.
evidence_level: source
checks:
- id: mint
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: contracts/Lazy.sol
  lines:
  - 59
  - 70
  has: require(hasRole(MINTER_ROLE, signer), "Signature invalid or unauthorized");
  says: mintToken recovers a signer for each token and requires it to hold the minter role
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: verify
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: contracts/Lazy.sol
  lines:
  - 110
  - 113
  has: return b.toEthSignedMessageHash().recover(sign);
  says: verify hashes the message and recovers its ECDSA signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the library calls ecrecover and treats a zero answer as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the call
  for:
  - what
- id: no-1271
  selector: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract has no legacy ERC-1271 check
  for:
  - evidence-1
  - justification
  - what
- id: price
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: initialPrice()(uint256)
  is: 300000000000000000
  says: the mint price is 0.3 ETH
  for:
  - evidence-3
  - what
- id: supply
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: totalSupply()(uint256)
  is: 76
  says: 76 of the 10,000 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: cap
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: contracts/Lazy.sol
  line: 62
  has: require(totalSupply() + amount <= 10000, "over the 10000");
  says: each mint must fit under the 10,000-token cap
  for:
  - evidence-3
  - what
- id: owner
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: owner()(address)
  is: '0xf08e0469565d481d4193de46d5f98b7c6463fc3d'
  says: the contract's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: hasrole
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xf08e0469565d481d4193de46d5f98b7c6463fc3d'
  is: true
  says: the owner's account holds the minter role at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: mintercode
  code: '0xf08e0469565d481d4193de46d5f98b7c6463fc3d'
  is: empty
  says: the minter's account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: minternonce
  nonce: '0xf08e0469565d481d4193de46d5f98b7c6463fc3d'
  is: 13
  says: the minter's account has sent 13 transactions
  for:
  - notes
- id: ctor
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: contracts/Lazy.sol
  lines:
  - 48
  - 52
  has: _setupRole(MINTER_ROLE, msg.sender);
  says: the constructor grants the minter role once, to the deployer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf08e0469565d481d4193de46d5f98b7c6463fc3d'
  is: false
  says: the owner does not hold the admin role that could grant minters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: granting a role requires the role's admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grantcall
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: grantRole(bytes32,address)()
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  from: '0xf08e0469565d481d4193de46d5f98b7c6463fc3d'
  reverts_with: missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: the owner's grantRole call reverts for the missing admin role
  for:
  - evidence-2
  - what
- id: payout
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: contracts/Lazy.sol
  lines:
  - 85
  - 89
  has: 'payable(owner1).call{value: (msg.value * shareamount1/ 10000)}("");'
  says: the payment is split to three wallets in the same call
  for:
  - notes
- id: caller
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: contracts/Lazy.sol
  lines:
  - 54
  - 57
  has: require(tx.origin == msg.sender, "The caller is another contract");
  says: the caller must be the account that sends the transaction
  for:
  - evidence-3
  - justification
  - what
- id: mintto
  source: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  file: contracts/Lazy.sol
  line: 68
  has: _mint(msg.sender, tokenId);
  says: a passing mint mints the token to the caller
  for:
  - justification
  - what
- id: noproxy
  storage: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - action
- id: noupgrade
  selector: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code unless its own code vouches; a 7702 delegation
    is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verifycall
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: verify(string,bytes)(address)
  args:
  - test
  - '0x64c7afb77502fd61dc0dc1176f25e780fdf1690f62165a5695e159aa3479bcc757f15a67abbf2bf49a97cbd73fae59b5766c29b94fedafa7fe65d66ce1eeca5c1b'
  is: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  says: verify recovers the test key from its message and signature
  for:
  - notes
- id: mintrefused
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: mintToken(uint256,string[],bytes[])()
  args:
  - 1
  - - test
  - - '0x64c7afb77502fd61dc0dc1176f25e780fdf1690f62165a5695e159aa3479bcc757f15a67abbf2bf49a97cbd73fae59b5766c29b94fedafa7fe65d66ce1eeca5c1b'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  override:
    '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signature invalid or unauthorized
  says: with the price zeroed, a valid signature from an account without the role is refused
  for:
  - what
- id: mintok
  call: '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c'
  fn: mintToken(uint256,string[],bytes[])()
  args:
  - 1
  - - test
  - - '0x64c7afb77502fd61dc0dc1176f25e780fdf1690f62165a5695e159aa3479bcc757f15a67abbf2bf49a97cbd73fae59b5766c29b94fedafa7fe65d66ce1eeca5c1b'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  override:
    '0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xe7c5fe740e7ba1eb1f550f213b6b969c31d4399bf099f32113bef3c59afd0a94': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the price zeroed and the role granted to the test key, the same call mints
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fed979ed, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Lazy 0xfed979ed (verified, not a proxy): mintToken recovers the fixed minter with ecrecover
    and requires it, with no ERC-1271 path. PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed: third-party:
    buyers send mintToken themselves and cannot make the minter vouch; the minter loses no funds. The minter role''s
    only holder is the owner 0xf08e...fc3d; DEFAULT_ADMIN_ROLE is never granted, so grantRole reverts and the key
    cannot be replaced. Minting is live: totalSupply 76 of the 10,000 cap and initialPrice 0.3 ETH. Refuter agreed
    with no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable minter role recovered by ecrecover with no ERC-1271 path; grantRole reverts; mint is live; no other card."
  claims: "93e44c0d47408be6f65ea4705939e8eec186c55a125c0dc899311ecb0996d2e4"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable minter role recovered by ecrecover with no ERC-1271 path; grantRole reverts; mint is live; no other card."
  claims: "93e44c0d47408be6f65ea4705939e8eec186c55a125c0dc899311ecb0996d2e4"
related: []
---

## What happens

Buyers mint with 0.3 ETH and an ECDSA signature from the minter role holder. The role is fixed to the owner, an account without code, with no way to replace it; 76 of 10,000 are minted. If the owner takes real code, buyers' mints revert; they submit the signature and cannot make it vouch.

## Evidence

- [The verified source](https://etherscan.io/address/0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c#code) recovers each mint signature with ECDSA and requires the minter role; an EIP-7702 delegation keeps working.
- [The minter key](https://etherscan.io/address/0xf08e0469565d481d4193de46d5f98b7c6463fc3d) is the contract's owner, an account without code; the constructor grants the role once and no admin exists to change it.
- [Minting](https://etherscan.io/address/0xfed979ed22a4bac7076ef094b4a5c2dd91956e5c#readContract) is open at the block: 76 of the 10,000 tokens are minted.

## Reviewer notes

### Mechanism

mintToken (contracts/Lazy.sol lines 59-70) checks msg.value == initialPrice * amount (line 61) and the 10,000 cap (line 62); per token it calls verify(message, sign) (line 64), requires hasRole(MINTER_ROLE, signer) (line 65), and mints to msg.sender (line 68). verify (lines 110-113) hashes keccak256(abi.encodePacked(message)), applies the eth-signed prefix and calls ECDSA.recover, which calls ecrecover with all gas (ECDSA.sol line 173) and reverts on a zero answer (lines 174-176, 191-193). The constructor calls _setupRole(MINTER_ROLE, msg.sender) once (Lazy.sol line 51); AccessControl v4.4.1 has no constructor; grantRole needs the role's admin (AccessControl.sol line 130), getRoleAdmin returns zero (DEFAULT_ADMIN_ROLE) and no account holds it, so the role has one member for good. At block 26,438,999 owner() and the minter role holder are 0xf08e…fc3d, an account without code (nonce 13); totalSupply is 76 of 10,000 and initialPrice is 0.3 ETH, so minting is open. Under EIP-8151 a recovery of an account with real code returns nothing, so mintToken reverts for every buyer; an EIP-7702 delegation still recovers. The buyer sends mintToken (callerIsUser, line 55); the contract never calls the signer's account (no ERC-1271 selector), so its code cannot run first to vouch; the buyer loses the mint (third-party). No function replaces the key and the contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the runtime code, and verify compares only the recovered address.
- Ruled out: a fixed gas amount: ECDSA calls ecrecover with all remaining gas (ECDSA.sol line 173).
- Ruled out: a setter or upgrade for the key: the constructor is the only role setup (Lazy.sol line 51); grantRole needs the admin role (AccessControl.sol line 130), which no account holds; the EIP-1967 slot is zero and there is no upgradeTo selector.
- Ruled out: a path closed for good: totalSupply is 76 of the 10,000 cap and initialPrice is 0.3 ETH, so minting is open.
- Ruled out: a signature relied on earlier and checked later: verify runs in the same call that mints.
- Ruled out: the minter sending a buyer's mint: callerIsUser requires tx.origin == msg.sender (line 55) and _mint mints to msg.sender (line 68), so the minter can mint only for itself.
- Ruled out: the minter already having real code: 0xf08e…fc3d has no code and nonce 13.
- Ruled out: another path that mints: _mint is called only in mintToken (line 68).
- Ruled out: the amended EIP-8151 covering this: the buyer sends the transaction and the contract never calls the minter's account, so it cannot vouch; the buyer loses the mint (unfixed: third-party).
- Ruled out: other copies: the dossier lists none.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
