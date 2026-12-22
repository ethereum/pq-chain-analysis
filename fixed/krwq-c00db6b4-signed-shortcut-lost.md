---
id: krwq-c00db6b4-signed-shortcut-lost
format: 2
title: KRWQ holders lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; approve stays a direct call, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc00db6b41473d065027f5ed6fada20fde75f142e'
  name: KRWQ
  code: verified
  code_url: https://etherscan.io/address/0x350b6b5cf2bda130a9bee0a3cda86ec88e71dcca#code
  proxy_of: '0x350b6b5cf2bda130a9bee0a3cda86ec88e71dcca'
  copies: 1
  upgradeable: 'yes'
  admin: '0xff85d94fabb650c086c83b112e7126048a5e31bb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve by direct call still
  works.
evidence_level: source
checks:
- id: impl
  storage: '0xc00db6b41473d065027f5ed6fada20fde75f142e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x350b6b5cf2bda130a9bee0a3cda86ec88e71dcca'
  says: the proxy runs the KRWQ implementation
  for:
  - what
- id: name
  call: '0xc00db6b41473d065027f5ed6fada20fde75f142e'
  fn: name()(string)
  is: KRWQ
  says: the token behind the proxy is initialized and named KRWQ
  for:
  - what
- id: supply
  call: '0xc00db6b41473d065027f5ed6fada20fde75f142e'
  fn: totalSupply()(uint256)
  is: '780683266039697263183271893'
  says: 'the token has supply at the block: it is in use'
  for:
  - what
- id: ownerbal
  call: '0xc00db6b41473d065027f5ed6fada20fde75f142e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x56398b89d53e8731bca8c1b06886cfb14bd6b654'
  is: '201282982273992299936339699'
  says: the token owner's own balance at the block
  for:
  - notes
- id: owner
  call: '0xc00db6b41473d065027f5ed6fada20fde75f142e'
  fn: owner()(address)
  is: '0x56398b89d53e8731bca8c1b06886cfb14bd6b654'
  says: the token owner at the block
  for:
  - notes
- id: owner-code
  code: '0x56398b89d53e8731bca8c1b06886cfb14bd6b654'
  is: contract
  says: the token owner is an account with code
  for:
  - notes
- id: admin-owner
  call: '0xff85d94fabb650c086c83b112e7126048a5e31bb'
  fn: owner()(address)
  is: '0x56398b89d53e8731bca8c1b06886cfb14bd6b654'
  says: the ProxyAdmin that can upgrade the proxy is owned by the same account
  for:
  - notes
- id: permit-rec
  source: '0x350b6b5cf2bda130a9bee0a3cda86ec88e71dcca'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x350b6b5cf2bda130a9bee0a3cda86ec88e71dcca'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 61
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x350b6b5cf2bda130a9bee0a3cda86ec88e71dcca'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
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
- who: r57-c00db6b4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KRWQ proxy running 0x350b6b5c: permit recovers with ECDSA against the named owner and reverts
    on an empty recovery, guarded only by deadline and nonce, no pause, no ERC-1271 (live path); approve sets the
    same allowance directly. Re-rated LOW to INFORMATIONAL, PQ-19. Proxy holds 0 ETH and 0 KRWQ. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ECDSA against named owner, only deadline and nonce guards (live); approve direct; no 1271"
  claims: "52cd6e82e28e574f37888239653605ad267bf08842248d8748720bcd2d52defd"
related: []
---

## What happens

The KRWQ token is live behind an upgradeable proxy, and its permit sets an allowance from the holder's ECDSA signature. A holder whose account takes real code stops recovering, so permit reverts; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://repo.sourcify.dev/1/0x350b6b5cf2bda130a9bee0a3cda86ec88e71dcca) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [approve](https://repo.sourcify.dev/1/0x350b6b5cf2bda130a9bee0a3cda86ec88e71dcca) sets the same allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin TransparentUpgradeableProxy whose EIP-1967 slot points at the KRWQ implementation 0x350b6b5c. KRWQ inherits OpenZeppelin ERC20Permit, ERC20Burnable and Ownable2Step and overrides neither permit nor _update. permit (ERC20Permit.sol lines 42-65) checks the deadline given in the call, builds the EIP-712 digest with the owner's next nonce, recovers the signer with ECDSA.recover (line 59, ecrecover in ECDSA.sol line 148) and reverts unless it equals the owner argument (line 60); there is no ERC-1271 branch. approve (ERC20.sol lines 120-124) sets the same allowance by a direct call. Path state at the block: live. Its guards are the per-call deadline, the per-owner nonce and the signer comparison; KRWQ has no pause flag, cap or window on permit. Through the proxy the token is initialized (name KRWQ, EIP-712 domain KRWQ version 1 on chain 1 at this address) with a supply of 780683266039697263183271893 base units. The token owner and the ProxyAdmin's owner are both 0x56398b89, an account with code (a Safe-style proxy).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A break with nobody migrating: ECDSA.recover calls the precompile through Solidity's ecrecover with all gas, so no fixed gas amount.
- Ruled out: A stored signer: permit compares the recovered address with the owner named in the call (line 60), not a stored key.
- Ruled out: A closed path: no pause, cap or window guards permit (KRWQ.sol overrides nothing on that path), and the token has supply at the block.
- Ruled out: Whose money: the owner 0x56398b89 holds 201282982273992299936339699 of the supply and the rest is held by others, but who the other holders are is not read, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
