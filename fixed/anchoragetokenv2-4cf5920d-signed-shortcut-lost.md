---
id: anchoragetokenv2-4cf5920d-signed-shortcut-lost
format: 2
title: USDGO permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the permit shortcut, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  name: AnchorageTokenV2
  code: verified
  code_url: https://etherscan.io/address/0xd8e25d31606e3f5b722396a936c76c028a8a72ab#code
  proxy_of: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  copies: 4
  family: 697ce1e97810c85d7e3b4b97479792a9
  upgradeable: 'yes'
  admin: '0xd93826bb299765c87d13aeba2a7e5d9b27a03956'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 85
impact: liveness
action: Tell holders to set allowances with approve once their account takes real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  says: the proxy's implementation slot holds 0xd8e25d31606e3f5b722396a936c76c028a8a72ab
  for:
  - what
- id: proxy-code
  code: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  is: contract
  bytes: 176
  says: the address runs a 176-byte proxy, not the token logic
  for:
  - notes
- id: impl-code
  code: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  is: contract
  bytes: 22894
  says: the implementation holds the token's 22,894 bytes of code
  for:
  - what
- id: erc20-base
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: src/AnchorageTokenV2.sol
  line: 45
  has: ERC20Upgradeable,
  says: the token inherits the ERC-20 implementation
  for:
  - what
- id: upgrade-selector
  selector: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation carries the UUPS upgrade entry point
  for:
  - what
- id: upgrade-hook
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: src/AnchorageTokenV2.sol
  line: 864
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: an upgrade is allowed only to an account holding UPGRADER_ROLE
  for:
  - what
- id: permit-recover
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: 'guard: permit''s only signature check is an ECDSA recovery'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: 'guard: the recovered address must equal the holder'
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 56
  has: if (block.timestamp > deadline) {
  says: 'guard: the only other test before the recovery is the caller''s deadline'
  for:
  - what
- id: permit-nonce
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 60
  has: keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline))
  says: 'guard: permit consumes the holder''s nonce once'
  for:
  - what
- id: permit-nomodifier
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 55
  has: ) public virtual {
  says: 'guard: permit carries no modifier, so pause and roles do not gate it'
  for:
  - evidence-1
  - what
- id: permit-write
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 297
  - 308
  has: $._allowances[owner][spender] = value;
  says: 'guard: the path ends by writing the allowance, with no pause or blocklist test'
  for:
  - evidence-2
  - what
- id: approve-call
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 27
  - '0x17ad8fa5a067c1d4b217ab42a17e3a3eea1c70d1e957e49e2eead22d658ba495'
  - '0x0e894c44df0a98ba66ea33208eaec5faab0f5cd9e100750ce12555d2a854931c'
  is: 0x
  says: a permit with a valid ECDSA signature succeeds at this address
  for:
  - evidence-3
  - what
- id: permit-ignores-code
  call: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 27
  - '0x17ad8fa5a067c1d4b217ab42a17e3a3eea1c70d1e957e49e2eead22d658ba495'
  - '0x0e894c44df0a98ba66ea33208eaec5faab0f5cd9e100750ce12555d2a854931c'
  is: 0x
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x60006000fd'
  says: 'permit never asks the owner''s account: it succeeds with a reverting stub there'
  for:
  - evidence-1
- id: permit-delegation
  call: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 4102444800
  - 27
  - '0x17ad8fa5a067c1d4b217ab42a17e3a3eea1c70d1e957e49e2eead22d658ba495'
  - '0x0e894c44df0a98ba66ea33208eaec5faab0f5cd9e100750ce12555d2a854931c'
  is: 0x
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01002222222222222222222222222222222222222222'
  says: a permit for an owner whose code is an EIP-7702 delegation succeeds
  for:
  - action
  - what
- id: nonces-zero
  call: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  fn: nonces(address)(uint256)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0
  says: the holder whose permit succeeds has not used a permit
  for:
  - notes
- id: erc3009-delegation
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: src/AnchorageTokenV2.sol
  line: 704
  has: if (codeLength == 0 || (codeLength == 23 && EIP7702Utils.fetchDelegate(signer) != address(0))) {
  says: an EIP-7702 delegation still validates an ERC-3009 signature by ECDSA
  for:
  - what
- id: erc3009-1271
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: src/AnchorageTokenV2.sol
  line: 711
  has: return codeLength > 0 && SignatureChecker.isValidERC1271SignatureNow(signer, hash, signature);
  says: for any other code the ERC-3009 check asks the account through ERC-1271
  for:
  - what
- id: erc3009-asks-code
  call: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  fn: cancelAuthorization(address,bytes32,bytes)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  is: 0x
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x631626ba7e60e01b60005260206000f3'
  says: an ERC-1271 answer from an authorizer with real code settles an ERC-3009 cancellation
  for:
  - evidence-3
  - what
- id: erc3009-plain-reverts
  call: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  fn: cancelAuthorization(address,bytes32,bytes)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - 0x
  reverts_with: '0x77c207f4'
  says: without an ERC-1271 answer the same cancellation reverts
  for:
  - notes
- id: recovery-all-gas
  source: '0xd8e25d31606e3f5b722396a936c76c028a8a72ab'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the builtin ecrecover, which forwards all gas
  for:
  - notes
- id: paused
  call: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  fn: paused()(bool)
  is: false
  says: the token is not paused at this block
  for:
  - what
- id: supply
  call: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  fn: totalSupply()(uint256)
  is: 52306000000
  says: the token has a supply at this address, so it is in use here
  for:
  - notes
- id: symbol
  call: '0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5'
  fn: symbol()(string)
  is: USDGO
  says: the token's symbol is USDGO
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4cf5920d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AnchorageTokenV2''s permit is its only ECDSA-only signed path: it recovers with ecrecover and
    compares with the owner named in the call, while the ERC-3009 authorizations already ask an account with code
    through ERC-1271 (line 711), so only permit is lost and a direct approve stays open. Re-rated LOW to INFORMATIONAL
    (migration notice, PQ-19). Live at the block (a valid permit succeeds, no pause). The card narrows the old claim,
    which was too broad. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and compares with the named owner, no 1271 on that path, while the ERC-3009 authorizations do ask ERC-1271 (line 711); permit live at the block, approve open"
  claims: "253dc761effdb5599f60ca2deb2853c3650663d16b37885d9640108ad42e92bf"
related: []
---

## What happens

USDGO is an upgradeable ERC-20 whose permit approves a spender by ECDSA signature alone. Permit is live; a holder whose account takes real code loses it and must approve directly. An EIP-7702 delegation keeps permit working; ERC-3009 authorizations ask an account with real code through ERC-1271.

## Evidence

- [permit](https://etherscan.io/address/0xd8e25d31606e3f5b722396a936c76c028a8a72ab#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xd8e25d31606e3f5b722396a936c76c028a8a72ab#code) sets the caller's own allowance with no signature, so the same act stays open.
- [USDGO](https://etherscan.io/address/0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5#code) accepts a permit from an EOA holder, and an ERC-3009 cancellation answered by an account with real code through ERC-1271.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, consumes the owner's nonce, recovers the signer with ECDSA.recover (line 64), requires it to equal owner (lines 65-67) and writes the allowance (line 69); nothing on that path reads the owner's code or calls isValidSignature. The write (ERC20Upgradeable.sol, lines 297-308) rejects only a zero owner or spender, so pause and the blocklist do not gate permit. AnchorageTokenV2's ERC-3009 entry points validate through _isValidAuthorizationSignature (src/AnchorageTokenV2.sol, lines 698-712): ECDSA for a signer without code or with a 23-byte 7702 delegation (line 704), and SignatureChecker.isValidERC1271SignatureNow (line 711) for any other code. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder while the ERC-3009 path asks the account. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance, and cancelAuthorization(bytes32) (src/AnchorageTokenV2.sol, lines 678-680) retires the caller's own nonce, both without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 or code-size branch in permit: the only permit implementation is ERC20PermitUpgradeable's (line 47), which calls ECDSA.recover and nothing else; the code-size branch exists only in AnchorageTokenV2._isValidAuthorizationSignature for ERC-3009 (line 704).
- Ruled out: The ERC-3009 signed functions as a lost path: for a signer with real code they ask the account through ERC-1271 (line 711), and a cancellation answered by ERC-1271 code at the authorizer settles (check erc3009-asks-code).
- Ruled out: A direct call missing beside the signed one: approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance with no signature, and cancelAuthorization(bytes32) (lines 678-680) retires the caller's own nonce.
- Ruled out: The signed path being closed: permit has no modifier, pause does not gate it, and a permit with a valid ECDSA signature succeeds at the block (check permit-live). The code has an upgrade path, so an upgrade could change it.
- Ruled out: A fixed or tight gas amount: the recovery is called with all gas, so nothing here fails for everyone at activation, and the dossier lists no replay of this address.
- Ruled out: Three other addresses run this code (the study's family count); this card is this address's own, and each copy is its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
