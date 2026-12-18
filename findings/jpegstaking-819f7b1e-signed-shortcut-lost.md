---
id: jpegstaking-819f7b1e-signed-shortcut-lost
format: 2
title: sJPEG holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Permit and delegateBySig fail once an account takes real code; approve and delegate still work, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  name: JPEGStaking
  code: verified
  code_url: https://etherscan.io/address/0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec#code
  proxy_of: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  copies: 2
  family: 41f55a0d72f09028972abf4ee590ecbf
  upgradeable: 'yes'
  admin: '0x76d41a069f92caa415e341b3f05aed1811114ef6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sJPEG holders whose accounts take real code to call approve and delegate directly; permit and delegateBySig
  stop for them.
evidence_level: source
checks:
- id: proxy-code
  code: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  is: contract
  bytes: 2141
  says: the address is a contract with 2,141 bytes of proxy code
  for:
  - what
- id: impl-slot
  storage: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  says: the EIP-1967 implementation slot names JPEGStaking
  for:
  - evidence-3
  - what
- id: admin-slot
  storage: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x76d41a069f92caa415e341b3f05aed1811114ef6'
  says: the EIP-1967 admin slot names the ProxyAdmin contract
  for:
  - notes
- id: admin-owner
  call: '0x76d41a069f92caa415e341b3f05aed1811114ef6'
  fn: owner()(address)
  is: '0x7A271674B5Fae043f42F183092f48fB06D6D551B'
  says: the ProxyAdmin owner is an account at 0x7A271674B5Fae043f42F183092f48fB06D6D551B
  for:
  - notes
- id: owner-code
  code: '0x7a271674b5fae043f42f183092f48fb06d6d551b'
  is: empty
  says: the ProxyAdmin owner has no code
  for:
  - notes
- id: proxyadmin-upgrade
  source: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the ProxyAdmin can replace the implementation when its owner calls upgrade
  for:
  - notes
- id: name
  call: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  fn: name()(string)
  is: sJPEG
  says: the proxy answers the token name sJPEG
  for:
  - evidence-3
  - what
- id: jpeg
  call: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  fn: jpeg()(address)
  is: '0xE80C0cd204D654CEbe8dd64A4857cAb6Be8345a3'
  says: the staking token is the JPEG token at 0xE80C0cd204D654CEbe8dd64A4857cAb6Be8345a3
  for:
  - evidence-3
- id: supply
  call: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply at the block is zero
  for:
  - evidence-3
  - what
- id: jpeg-balance
  call: '0xe80c0cd204d654cebe8dd64a4857cab6be8345a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  is: '0'
  says: the staking contract holds no JPEG at the block
  for:
  - notes
- id: stake
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: contracts/staking/JPEGStaking.sol
  lines:
  - 31
  - 39
  has: _mint(msg.sender, _amount);
  says: stake takes JPEG from the caller and mints sJPEG to the caller
  for:
  - what
- id: impl-inherits
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: contracts/staking/JPEGStaking.sol
  line: 11
  has: contract JPEGStaking is ERC20VotesUpgradeable, ReentrancyGuardUpgradeable
  says: JPEGStaking inherits the ERC20Votes token with permit
  for:
  - notes
- id: permit-recover
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 62
  - 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered signer equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: _approve(owner, spender, value);
  says: permit sets the owner's allowance to the spender after the signature check
  for:
  - what
- id: permit-reverts
  call: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '9999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: permit is reachable on the proxy and rejects a bad signature
  for:
  - evidence-1
- id: delegate-sig
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 155
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer of the delegation with ECDSA
  for:
  - evidence-2
  - what
- id: delegate-set
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 162
  has: return _delegate(signer, delegatee);
  says: delegateBySig sets the recovered signer's delegate to the delegatee
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-sig-reverts
  call: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0'
  - '9999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: delegateBySig is reachable on the proxy and rejects a bad signature
  for:
  - evidence-2
- id: delegate-direct
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 139
  - 141
  has: return _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's own delegate with no signature
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 137
  - 140
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x819f7b1e52b9a70e0848148d44b3676819d81667'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: approve on the proxy returns true for a direct call from a holder
  for:
  - evidence-2
  - what
- id: recover-builtin
  source: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, not a low-level call with a gas amount
  for:
  - what
- id: no-1271
  selector: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature(bytes32,bytes) function
  for:
  - notes
- id: no-1271-legacy
  selector: '0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 isValidSignature(bytes,bytes) function
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-819f7b1e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: JPEGStaking proxy: permit and delegateBySig recover the signer with ECDSA (JPEGStaking.sol 103-113,
    131-137) and compare against the holder; approve and delegate set the same state directly without a signature
    (117-120, 126-128). The implementation has no ERC-1271 selector; supply is 0 at the block, staking still mints
    on stake. Re-rated LOW to INFORMATIONAL (PQ-19): only the signed shortcut stops when a holder''s account takes
    real code; the direct calls remain. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: permit and delegateBySig recover the signer with ECDSA in the JPEGStaking implementation, while approve and delegate stay direct calls; no ERC-1271 path is present and supply is zero at the block."
  claims: "cbe6ed85499de78f814f007b6b0f22446ba7cb2f6c560b514c03dcc8168fe713"
related: []
---

## What happens

sJPEG is a staking token behind a proxy; permit sets an allowance and delegateBySig a delegate from ECDSA signatures. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working. Calling approve or delegate directly still does the same; total supply at the block is zero.

## Evidence

- [permit](https://etherscan.io/address/0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec#code) recovers the signer with ECDSA and requires the signer to equal the owner named in the call.
- [delegateBySig](https://etherscan.io/address/0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec#code) recovers the signer with ECDSA and sets that signer's delegate; [approve](https://etherscan.io/address/0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec#code) sets the caller's own allowance directly.
- [The token](https://etherscan.io/address/0x819f7b1e52b9a70e0848148d44b3676819d81667#readContract) is initialized as sJPEG behind the proxy, and its total supply at the block is zero.

## Reviewer notes

### Mechanism

JPEGStaking at 0xe7bf6199cbdd9343480ffcc4e476317cd15be5ec runs behind the proxy at 0x819f7b1e52b9a70e0848148d44b3676819d81667 (EIP-1967 implementation slot). JPEGStaking.sol line 11 inherits ERC20VotesUpgradeable, hence ERC20PermitUpgradeable. permit (draft-ERC20PermitUpgradeable.sol lines 47-66) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (line 62), requires it to equal the owner argument (line 63), then calls _approve(owner, spender, value) (line 65). delegateBySig (ERC20VotesUpgradeable.sol lines 146-163) recovers the signer the same way (line 155), checks its nonce (line 161), then calls _delegate(signer, delegatee) (line 162). ECDSAUpgradeable.tryRecover calls the ecrecover builtin (ECDSAUpgradeable.sol line 170) and treats address(0) as an invalid signature (lines 171-173), so under EIP-8151 an account with real code cannot use either signed path. approve (ERC20Upgradeable.sol lines 137-140) and delegate (ERC20VotesUpgradeable.sol lines 139-141) set the caller's own allowance or delegate with no signature. At block 26,438,999 name() is sJPEG, jpeg() is 0xE80C0cd204D654CEbe8dd64A4857cAb6Be8345a3, totalSupply() is 0, the contract holds no JPEG, and ProxyAdmin 0x76d41a069f92caa415e341b3f05aed1811114ef6 (owner 0x7A271674B5Fae043f42F183092f48fB06D6D551B, no code) can upgrade it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: no isValidSignature function exists (both selectors absent); both signed paths only call ECDSAUpgradeable.recover.
- Ruled out: Direct path: approve (ERC20Upgradeable.sol lines 137-140) and delegate (ERC20VotesUpgradeable.sol lines 139-141) act for the caller with no signature; approve on the proxy returns true, so nothing is locked.
- Ruled out: Fixed gas: the only recovery is the ecrecover builtin at ECDSAUpgradeable.sol line 170, with no literal gas amount in the source.
- Ruled out: Stored signer: permit compares the recovered address with the owner argument and delegateBySig uses it as the delegator; no stored key can be rotated.
- Ruled out: State at the block: totalSupply() is 0 and the contract holds no JPEG; the proxy is initialized (name sJPEG, jpeg() set), not an implementation, so the notice applies to holders that stake later.
- Ruled out: Upgradeable: the admin slot names ProxyAdmin 0x76d4..., owned by 0x7A27... (no code); ProxyAdmin.upgrade is onlyOwner, so the team can replace the implementation.
- Ruled out: Copies: the row records 2 addresses running this code; this card states this address's own state only.
- Ruled out: EIP-8151 still recovers an EIP-7702 delegation; only accounts with real code lose the signed paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
