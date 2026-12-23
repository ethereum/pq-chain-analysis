---
id: simpletoken-2e8b7190-signed-shortcut-lost
format: 2
title: avETH MAX holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  name: SimpleToken
  code: verified
  code_url: https://etherscan.io/address/0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1#code
  proxy_of: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs at this address has an EIP-2612 permit function
  for:
  - what
- id: permit-ecdsa
  source: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: permit-owner
  source: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: permit-runs
  call: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4CD3487c9c2af9b295d190a2172507223c8bA23f'
  - '0x1111111111111111111111111111111111111111'
  - 1000000000000000000
  - 2000000000
  - 27
  - '0xc3ee0dcad3ba637ee4d4049463b8c6eab07a67d9729556c0adbeabc94a20a820'
  - '0x05951933ac9afae8a3431253e26d091612d65caa3b989fb835cdd74bb8a23f65'
  from: '0x2222222222222222222222222222222222222222'
  is: 0x
  says: a permit signed by an account without code is accepted at this address, submitted by another account
  for:
  - evidence-1
  - what
- id: permit-rejects
  call: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4CD3487c9c2af9b295d190a2172507223c8bA23f'
  - '0x1111111111111111111111111111111111111111'
  - 1000000000000000000
  - 2000000000
  - 28
  - '0xc3ee0dcad3ba637ee4d4049463b8c6eab07a67d9729556c0adbeabc94a20a820'
  - '0x05951933ac9afae8a3431253e26d091612d65caa3b989fb835cdd74bb8a23f65'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x4b800e46'
  says: a signature that recovers another address is rejected with ERC2612InvalidSigner
  for:
  - evidence-1
- id: ecdsa-throws
  source: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 169
  - 175
  has: revert ECDSAInvalidSignature();
  says: a failed recovery throws ECDSAInvalidSignature, so permit reverts rather than trying another scheme
  for:
  - what
- id: ecrecover-builtin
  source: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the builtin ecrecover, not a low-level call with a fixed gas amount
  for:
  - notes
- id: ecrecover-gas
  bytecode: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  has: 5afa
  says: the code's only static call is made with the gas remaining, so no fixed gas amount is passed
  for:
  - notes
- id: approve-fn
  selector: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 152
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
- id: permit-gasless
  source: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 19
  has: need to send a transaction, and thus is not required to hold Ether at all
  says: permit is the path for a holder that does not send a transaction
  for:
  - what
- id: proxy-delegate
  source: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/proxy/Proxy.sol
  lines:
  - 22
  - 33
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: a call to this address runs the implementation's code through the proxy's delegatecall
  for:
  - notes
- id: token-name
  call: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  fn: name()(string)
  is: avETH MAX
  says: the token at this address answers to the name avETH MAX
  for:
  - evidence-3
  - what
- id: token-symbol
  call: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  fn: symbol()(string)
  is: avETHx
  says: the token's symbol is avETHx
  for:
  - evidence-3
- id: supply
  call: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  fn: totalSupply()(uint256)
  is: '1308963273440003300414'
  says: 1,308.96 tokens (18 decimals) exist at the block
  for:
  - evidence-3
- id: admin-slot
  storage: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot of this proxy is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgrade function
  for:
  - upgradeable
- id: balance-proxy
  call: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  is: '0'
  says: the proxy holds none of its own tokens
  for:
  - notes
- id: balance-impl
  call: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1'
  is: '0'
  says: the implementation holds none of the tokens
  for:
  - notes
- id: balance-admin
  call: '0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd4d23209aae8630bf386b7393763a5b7865e57cb'
  is: '0'
  says: the default admin holds none of the tokens
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the specification: ecrecover returns nothing for an account with real code, and a 7702 delegation still
    recovers'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2e8b7190, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0x2e8b7190, an EIP-1967 proxy whose implementation 0x1411f6d1 has verified source read at the block:
    the avETH MAX token (symbol avETHx). Its EIP-2612 permit recovers the holder with ECDSA and requires the recovered
    address to be the holder named in the call, with no contract-signature path, so a holder whose account takes
    real code loses permit while approve still sets the allowance directly; an EIP-7702 delegation keeps working.
    A real permit call at the block accepts a signature from a code-less account submitted by another account and
    the same signature with v=28 reverts ERC2612InvalidSigner, so the recovery is compared with the holder. INFORMATIONAL,
    PQ-19, impact liveness: only the gasless permit path stops. The proxy''s EIP-1967 admin slot is empty and the
    implementation holds no upgrade selector, so the header says upgradeable no; the tool read no activity leads,
    so activity stays not established. One fresh refuter read the card and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless the signer equals the named owner (ERC20PermitUpgradeable.sol:66-71); approve stays direct, with no ERC-1271 and no upgrade path, so the notice holds."
  claims: "30d8bcfbd6591614f5ef6532589d43199ed454700cfe210ee7070beb9b3781a4"
related: []
---

## What happens

The avETH MAX token sets a spender's allowance when a holder calls approve, or when a permit signature recovers that holder. A holder whose account takes real code loses permit but can still approve; an EIP-7702 delegation keeps working. Nothing is locked; only the gasless permit path stops.

## Evidence

- [permit](https://etherscan.io/address/0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1#code) recovers the signer with ECDSA and requires it to be the holder named in the call; no contract signature is asked.
- [approve](https://etherscan.io/address/0x1411f6d18d4e0015ee2dc22d4f7b6893dedbdbe1#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/token/0x2e8b7190ee84e7ac757ddff42ba14d4eae24b865) answers to avETH MAX (symbol avETHx) and has 1,308.96 avETHx in supply.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 49-72) hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (line 66) and reverts unless the recovered address is the owner named in the call (lines 67-69); it never asks the owner's account. ECDSA.recover (ECDSA.sol, lines 160-164) throws ECDSAInvalidSignature when tryRecover fails (line 173), and tryRecover calls the builtin ecrecover (line 148); the code's only STATICCALL is made with the gas remaining, so no gas amount is fixed. approve (ERC20Upgradeable.sol, lines 149-152) sets the caller's own allowance with no signature. Calls to this address reach the implementation through the proxy's delegatecall fallback (Proxy.sol, lines 22-33 and 58-59). At the block the proxy answers name() avETH MAX and symbol() avETHx, totalSupply is 1,308.96e18, the EIP-1967 admin slot is empty and the implementation has no upgrade function, so the code cannot be replaced.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: permit calls ECDSA.recover only, and the code holds no isValidSignature selector in either form.
- Ruled out: a permit signature another party holds and re-checks later: a permit is checked in the same call that uses it, so it is a notice, not a re-checked signature.
- Ruled out: a missing direct call: approve(address,uint256) is present and sets the caller's own allowance, so the same act stays open.
- Ruled out: this address being an unused implementation: it is the proxy, and name(), symbol() and totalSupply() answer here, so the token is in use at this address.
- Ruled out: a fixed gas amount given to the recovery, which would fail for everyone: ECDSA.tryRecover calls the builtin ecrecover, and the code's only static call is made with the gas remaining.
- Ruled out: an upgrade that would let permit accept contract signatures: the EIP-1967 admin slot is empty and the implementation holds no upgradeToAndCall or proxiableUUID selector, so the code cannot be replaced.
- Ruled out: who holds the 1,308.96 tokens: not established; the proxy, the implementation and the default admin hold none, and the card says nothing about the holders.
- Ruled out: how often the token is used: not established (the dossier holds no activity leads), so the card makes no claim about it.
- Ruled out: the ECDSA signature a quantum computer could forge on the same permit: that exposure is a separate rated issue, not what this notice says.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
