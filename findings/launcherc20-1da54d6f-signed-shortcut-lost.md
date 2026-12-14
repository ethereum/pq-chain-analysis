---
id: launcherc20-1da54d6f-signed-shortcut-lost
format: 2
title: Escape holders whose accounts take real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  name: LaunchERC20
  code: verified
  code_url: https://etherscan.io/address/0x98642b5ac10167c2794729f196dcaa4db9cefa66#code
  proxy_of: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  copies: 14
  family: 0aec9120762d5a6c7269fd0c79b11a83
  upgradeable: 'no'
  admin: '0x4b871b66d9e13ebb5499b07300a0a4f2d9c8f732'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call still sets the
  same allowance.
evidence_level: source
checks:
- id: clone
  code: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  is: contract
  bytes: 45
  says: 'this address runs 45 bytes of code: a minimal proxy, not the token logic'
  for:
  - evidence-3
- id: clone-target
  bytecode: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  has: 7398642b5ac10167c2794729f196dcaa4db9cefa665af43d
  says: the proxy's code delegates every call to 0x98642b5ac10167c2794729f196dcaa4db9cefa66
  for:
  - evidence-1
- id: permit-fn
  selector: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code carries the permit entry point
  for:
  - what
- id: approve-fn
  selector: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  fn: approve(address,uint256)
  says: the running code carries the direct approve entry point
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 contract-signature check is in the running code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy contract-signature check is in the running code
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the permit
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets-allowance
  source: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: an accepted permit sets the same allowance approve sets
  for:
  - what
- id: permit-gate
  source: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  file: src/LaunchERC20.sol
  line: 718
  has: if (!permitEnabled) revert PermitDisabled();
  says: permit is refused while the token's permit flag is off
  for:
  - notes
- id: ecrecover
  source: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 193
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: the recovery is the ecrecover precompile, and a zero answer is refused
  for:
  - notes
- id: approve-body
  source: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: a holder sets its own allowance with a direct approve call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  data: '0xd505accf000000000000000000000000a50b861390493127a64f4e759decdbd706b1216f000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c6d65cf30b85908de3bba0bf5ff89303b86d7322984ab8c4a616087458abbe6d70f81eaefb7df7933843ae221ebe87ce46d0b0e287d002f7fe8c862393f35b541'
  from: '0xa50b861390493127a64f4e759decdbd706b1216f'
  is: 0x
  says: a permit signed by a fresh account is accepted at the block
  for:
  - evidence-3
  - what
- id: approve-call
  call: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0xa50b861390493127a64f4e759decdbd706b1216f'
  is: true
  says: a fresh account's approve call returns true at the block
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - evidence-3
  - what
- id: token-name
  call: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  fn: name()(string)
  is: Escape
  says: the token's name is Escape
  for:
  - what
- id: symbol
  call: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  fn: symbol()(string)
  is: ESC
  says: the token's symbol is ESC
  for:
  - what
- id: owner
  call: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  fn: owner()(address)
  is: '0x4b871b66d9e13ebb5499b07300a0a4f2d9c8f732'
  says: the token's owner is 0x4b871b66d9e13ebb5499b07300a0a4f2d9c8f732
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4b871b66d9e13ebb5499b07300a0a4f2d9c8f732'
  is: 1000000000000000000000000000
  says: the owner holds the whole supply at the block
  for:
  - evidence-3
  - what
- id: permit-on
  call: '0x1da54d6f2891c71d28b36194a08054ece0cd5f30'
  fn: permitEnabled()(bool)
  is: true
  says: the token's permit flag is on at the block
  for:
  - what
- id: owner-delegation
  code: '0x4b871b66d9e13ebb5499b07300a0a4f2d9c8f732'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account holds an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: impl-uninitialized
  call: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the implementation was never initialized: owner() there is the zero address'
  for:
  - notes
- id: impl-constructor
  source: '0x98642b5ac10167c2794729f196dcaa4db9cefa66'
  file: src/LaunchERC20.sol
  lines:
  - 254
  - 258
  has: constructor() { _disableInitializers(); }
  says: the implementation disables its initializers in the constructor
  for:
  - notes
- id: eip-8151-spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns an address only for empty code or a 7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1da54d6f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: this address is a 45-byte EIP-1167 clone that runs LaunchERC20 at 0x98642b5ac10167c2794729f196dcaa4db9cefa66
    (the tool reads the implementation as proxy_of; the chain shows the clone is the token in use), with the whole
    1e27 supply held by its owner 0x4b871b66... at the block. Its only signed shortcut is ERC-2612 permit, ECDSA-only
    (neither ERC-1271 selector in the code; a wrong-spender permit reverts ERC2612InvalidSigner), beside approve,
    which sets the same allowance for the caller, so a holder whose account takes real code loses only the signed
    way. The path is live: permitEnabled() is true and a permit signed by a fresh account succeeds in an eth_call
    at the block, and the code has no permit setter. The refuter agreed with no objection and re-ran all 23 checks
    itself. The row stands for 14 addresses with the same code; the card is this address alone.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The clone's permit recovers with ECDSA and requires the holder named in it (no ERC-1271 selector), while approve sets the same allowance for the caller; a fresh account's permit succeeds at the block."
  claims: "cbb6d64c2a4136602d39a505e7566db1d513368cf746af04e51f8d67aa077b3e"
related: []
---

## What happens

The Escape token lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code loses the permit and keeps approve; an EIP-7702 delegation still works. The token is live at this block and its whole supply sits with its owner.

## Evidence

- The [verified source](https://etherscan.io/address/0x98642b5ac10167c2794729f196dcaa4db9cefa66#code) recovers each permit with ECDSA and requires the signer to be the holder named in it; no contract-signature check exists.
- The same allowance is set by [approve](https://etherscan.io/address/0x98642b5ac10167c2794729f196dcaa4db9cefa66#code), which a holder calls for itself.
- [The token](https://etherscan.io/address/0x1da54d6f2891c71d28b36194a08054ece0cd5f30) has a nonzero supply at this address, held entirely by its owner 0x4b871b66d9e13ebb5499b07300a0a4f2d9c8f732 at the block, and a permit signed by a fresh account is accepted.

## Reviewer notes

### Mechanism

This address is a 45-byte EIP-1167 clone: its code pushes 0x98642b5ac10167c2794729f196dcaa4db9cefa66 and delegates every call to it, so its state is read at the clone and its source is the implementation's. LaunchERC20.permit (src/LaunchERC20.sol, line 709) refuses while permitEnabled is false (line 718) and calls ERC20PermitUpgradeable.permit (lines 47-70), which builds the EIP-712 permit digest, recovers the signer with ECDSA.recover (line 64) and reverts unless it equals the holder named in the call (line 65) before setting the allowance with _approve (line 69). ECDSA.recover is the ecrecover precompile (ECDSA.sol, line 191) and refuses a zero answer (lines 192-193); the change makes ecrecover answer zero for an account with real code, so that holder's permit reverts, while a 7702 delegation still recovers. approve (ERC20Upgradeable.sol, lines 143-147) sets _msgSender()'s allowance with no signature. No isValidSignature selector is in the code. At block 26,438,999 permitEnabled is true, the owner 0x4b871b66d9e13ebb5499b07300a0a4f2d9c8f732 holds the whole supply, and a permit signed by a fresh account returns success in an eth_call.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: An ERC-1271 or code-test path for holders with real code: neither isValidSignature selector is in the running code, and permit calls only ECDSA.recover (lines 60-69).
- Ruled out: Another signed function in the code: the verified source's only ecrecover call is ECDSA.sol line 191, and permit is its only caller.
- Ruled out: An unused clone or an implementation never initialized: totalSupply() at the clone is nonzero and its owner holds all of it, so this address is in use; the implementation 0x98642b5ac10167c2794729f196dcaa4db9cefa66 disables its initializers in the constructor and its owner() is the zero address, so it is not a second address in use, and 13 other addresses run the same code.
- Ruled out: A closed permit path: permitEnabled() is true at the block, a permit signed by a fresh account succeeds, and no function in the source writes the flag except initialize.
- Ruled out: A pause or window on the permit path: a fresh account's permit and approve calls both succeed at the block.
- Ruled out: A fixed gas budget on the recovery: the code calls ecrecover directly (ECDSA.sol, line 191), so the call forwards all gas and the change's extra cost cannot fail it.
- Ruled out: A holder who loses anything by this: the owner's account holds an EIP-7702 delegation at the block, 23 bytes ending 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b, which keeps recovering; the notice is for holders whose accounts take real code.
- Ruled out: A replay of a real transaction for this code family: none is listed, so the card cites none and claims nothing about gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
