---
id: gelatometabox-60c5f775-signed-shortcut-lost
format: 2
title: Dormant Gelato Meta Box refuses relayed calls from accounts with real code
status: candidate
severity: INFORMATIONAL
justification: Dormant at the block (no signer on Gelato's diamond); a user with real code cannot use the relay
  or vouch.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60c5f77578b095a34d064a3e736f3a7beb765c0d'
  name: GelatoMetaBox
  code: verified
  code_url: https://etherscan.io/address/0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022#code
  proxy_of: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6a0a93cd6d6fb7a36bf6234ef4650bf9474e7682'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Add checker and executor signers to Gelato's diamond or accept ERC-1271 before relayed calls work; tell
  users to finish them first.
evidence_level: source
checks:
- id: only-gelato
  source: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  file: contracts/GelatoMetaBox.sol
  line: 46
  has: require(msg.sender == gelato, "Only callable by gelato");
  says: only the fixed gelato address may call the relay
  for:
  - evidence-1
  - justification
  - what
- id: relay-fn
  source: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  file: contracts/GelatoMetaBox.sol
  line: 103
  has: ) external onlyGelato {
  says: metaTxRequestGasTankFee is the relay entry, gated by onlyGelato
  for:
  - evidence-1
  - what
- id: user-sig
  source: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  file: contracts/GelatoMetaBox.sol
  line: 124
  has: _verifyMetaTxRequestSignature(_req, _userSignature, _req.user);
  says: the request's signature is checked against the user named in the request
  for:
  - action
  - evidence-1
  - what
- id: sponsor-sig
  source: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  file: contracts/GelatoMetaBox.sol
  lines:
  - 126
  - 132
  has: if (_req.user != _req.sponsor) {
  says: a sponsor different from the user must also sign the request
  for:
  - notes
- id: tryrecover
  source: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  file: contracts/base/GelatoMetaBoxBase.sol
  lines:
  - 51
  - 54
  has: ECDSA.tryRecover(
  says: the signature is recovered with OpenZeppelin's ECDSA library
  for:
  - evidence-1
  - what
- id: match
  source: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  file: contracts/base/GelatoMetaBoxBase.sol
  lines:
  - 55
  - 58
  has: error == ECDSA.RecoverError.NoError && recovered == _expectedSigner,
  says: the recovery must succeed and equal the expected signer or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile, forwarding the remaining gas
  for:
  - what
- id: ecrecover-empty
  source: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 174
  - 176
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is reported as an invalid signature
  for:
  - justification
  - what
- id: target-call
  source: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  file: contracts/GelatoMetaBox.sol
  lines:
  - 136
  - 138
  has: abi.encodePacked(_req.data, _req.user)
  says: the relay calls the target with the request data and the user's address appended
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - action
  - what
- id: gelato-addr
  call: '0x60c5f77578b095a34d064a3e736f3a7beb765c0d'
  fn: gelato()(address)
  args: []
  is: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  says: the fixed caller at the block is Gelato's contract
  for:
  - evidence-1
  - what
- id: gelato-code
  code: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  is: contract
  bytes: 5483
  says: the fixed caller has contract code at the block
  for:
  - justification
  - what
- id: owner
  call: '0x60c5f77578b095a34d064a3e736f3a7beb765c0d'
  fn: owner()(address)
  args: []
  is: '0x6a0a93cd6d6fb7a36bf6234ef4650bf9474e7682'
  says: the EIP-173 proxy owner at the block can upgrade the implementation
  for:
  - notes
- id: gastank-admin
  call: '0x60c5f77578b095a34d064a3e736f3a7beb765c0d'
  fn: gasTankAdmin()(address)
  args: []
  is: '0x3bec8d1f7bcb11f9c5cdf56e0d72a26040b2338f'
  says: the proxy's gas tank admin is set at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x60c5f77578b095a34d064a3e736f3a7beb765c0d'
  is: '0'
  says: the Meta Box holds no ETH at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and needs a vouch from its code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: diamond-checkers
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: checkerSigners()(address[])
  args: []
  is: []
  says: no checker signer is registered on Gelato's diamond at the block
  for:
  - evidence-1
  - justification
  - what
- id: diamond-executors
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: executorSigners()(address[])
  args: []
  is: []
  says: no executor signer is registered on Gelato's diamond at the block
  for:
  - evidence-1
  - justification
  - what
- id: facet-execsig
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x09c56431'
  is: '0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4'
  says: execWithSig is served by ExecWithSigFacet 0x1c410b31
  for:
  - what
- id: facet-execsigs
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x4522589f'
  is: '0x1480408655562b64cbca6e677ce7e6f810dcb682'
  says: execWithSigs is served by ExecWithSigsFacet 0x14804086
  for:
  - what
- id: facet-no-old-exec
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xb87b0b4c'
  is: '0x0000000000000000000000000000000000000000'
  says: the exec(address,bytes,address) function used by the last relay transaction is no longer served by the diamond
  for:
  - what
- id: execsig-checker
  source: '0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4'
  file: contracts/facets/base/ExecWithSigBase.sol
  lines:
  - 81
  - 85
  has: _isCheckerSigner(checkerSigner)
  says: execWithSig reverts unless the recovered checker signature is a registered checker signer
  for:
  - action
  - justification
  - what
- id: execsigs-executor
  source: '0x1480408655562b64cbca6e677ce7e6f810dcb682'
  file: contracts/facets/base/ExecWithSigsBase.sol
  lines:
  - 83
  - 87
  has: _isExecutorSigner(executorSigner)
  says: execWithSigs reverts unless the recovered executor signature is a registered executor signer
  for:
  - action
  - justification
  - what
- id: execsigs-checker
  source: '0x1480408655562b64cbca6e677ce7e6f810dcb682'
  file: contracts/facets/base/ExecWithSigsBase.sol
  lines:
  - 105
  - 109
  has: _isCheckerSigner(checkerSigner)
  says: execWithSigs also requires a registered checker signer
  for:
  - action
  - what
- id: add-checker-owner
  source: '0x5e1adfc15b76edfb760691df1f8a9d797f27cca7'
  file: contracts/facets/SignerFacet.sol
  lines:
  - 69
  - 71
  has: onlyOwner
  says: only the diamond owner can add checker signers
  for:
  - action
- id: diamond-owner
  call: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  fn: owner()(address)
  args: []
  is: '0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b'
  says: the diamond's owner is Safe 0xeD5cF41
  for:
  - action
- id: diamond-threshold
  call: '0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b'
  fn: getThreshold()(uint256)
  args: []
  is: 3
  says: the owner Safe requires three signatures
  for:
  - action
- id: diamond-owners
  call: '0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b'
  fn: getOwners()(address[])
  args: []
  is:
  - '0xebD4919C075417a86F19713dADe101852867A04F'
  - '0xEeD1Edd7599F2991159e3Fe71CC2010E9590037e'
  - '0xf0c1d7d38972c117F899Ea190afd6FeEee04E5fd'
  - '0x691C2EF68e25E620fa6cAdE2728f6aE34F37aAD2'
  - '0xAabB54394E8dd61Dd70897E9c80be8de7C64A895'
  - '0x6a0A93Cd6d6FB7a36bF6234ef4650Bf9474e7682'
  says: the owner Safe has six owners
  for:
  - action
- id: diamond-owner-code
  code: '0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b'
  is: contract
  says: the diamond's owner is a contract (Safe)
  for:
  - action
- id: proxy-owner-code
  code: '0x6a0a93cd6d6fb7a36bf6234ef4650bf9474e7682'
  is: delegation
  bytes: 23
  says: the proxy owner is an EIP-7702 delegated account
  for:
  - notes
- id: proxy-owner-nonce
  nonce: '0x6a0a93cd6d6fb7a36bf6234ef4650bf9474e7682'
  min: 1
  says: the proxy owner has sent transactions
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60c5f775, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card does not state that the relay is dormant at the block: the Meta Box''s only
    caller is Gelato''s diamond 0x3caca7, whose execWithSig and execWithSigs require a registered checker signer
    (and executor signer), and checkerSigners() and executorSigners() both return [] at block 26,438,999, so no
    relay can be called until the diamond''s owner Safe (3-of-6) adds signers; the title and justification should
    say so too.; action: it speaks as if relayed calls work today; it should say the re (the card was edited after
    this answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Gelato Meta Box proxy (EIP-173 proxy to GelatoMetaBox 0x2ea7b5d4): the relay recovers a user''s
    ECDSA signature over the request and calls the target with the user''s address appended; only the fixed Gelato
    caller (its diamond 0x3caca7b4...) may submit, so a user whose account takes real code cannot use the relay
    or vouch first; the target can still be called directly (the last relay''s HelloWorld accepts a direct call),
    so PQ-19 signed-shortcut-lost, INFORMATIONAL, unfixed: no-vouch, not entry-by-own-signature-only. Corrected
    after the refuter: title, justification, What happens, evidence, action and ruled out now state the relay is
    dormant at the block (the diamond''s checkerSigners and executorSigners are empty; execWithSig and execWithSigs
    require a registered signer; its owner Safe 3-of-6 can add signers; the proxy owner can upgrade), and the action
    says to add signer or accept ERC-1271 first; the two questions were narrowed to the targets not listed and blocks
    not read. Card is a candidate (open questions).'
- who: "reader-182"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyGelato relay recovers the user (line 124) then calls the target; the diamond has no checker or executor signer, owner Safe can add them; no ERC-1271; PQ-19 no-vouch, dormant."
  claims: "bff1898af9699c0f5dc8cfa46cc5395378f1e14152b2147dad88010b8103dbec"
related: []
---

## What happens

Gelato's Meta Box recovers a user's ECDSA signature and calls the target with that address appended. Only the fixed caller sends it, so a user with real code cannot use the relay or vouch; an EIP-7702 delegation still works. Dormant at the block: Gelato's diamond has no checker or executor signer.

## Evidence

- [metaTxRequestGasTankFee](https://etherscan.io/address/0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022#code) recovers the user's ECDSA signature and requires it to equal the user named; only the fixed Gelato caller submits it, and its diamond has no checker or executor signer.
- [metaTxRequestGasTankFee](https://etherscan.io/address/0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022#code) then calls the target with the request data and the user's address appended, so the target acts for the user.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

metaTxRequestGasTankFee (GelatoMetaBox.sol 97-162) is onlyGelato: msg.sender must equal the immutable gelato (45-48, 55-56), 0x3caca7b48d0573d793d3b0279b5f0029180e83b6. It checks the fields and nonce, then _verifyMetaTxRequestSignature(_req, _userSignature, _req.user) (124). _verifyMetaTxRequestSignature (GelatoMetaBoxBase.sol 36-59) calls ECDSA.tryRecover (51-54), which calls ecrecover (ECDSA.sol 173) and maps an empty answer to InvalidSignature (174-176), and requires NoError and recovered == _expectedSigner (55-58). It requires _req.target to be a contract (135) and calls it with _req.gas and abi.encodePacked(_req.data, _req.user) (136-138). Under EIP-8151 ecrecover returns empty for an account with real code, so the request reverts; only the fixed gelato caller submits, so the signer's code cannot run first to vouch. Neither ERC-1271 selector is in the runtime code. The EIP-173 proxy owner 0x6a0a93cd6d6fb7a36bf6234ef4650bf9474e7682 can upgradeTo (EIP173Proxy.sol 61-63). The only caller, Gelato's diamond 0x3caca7b48d0573d793d3b0279b5f0029180e83b6, is dormant at the block: checkerSigners() and executorSigners() both return []; execWithSig and execWithSigs require a registered signer; its owner Safe 0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b (3-of-6) can add signers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code; no branch asks the account.
- Ruled out: Stored or fixed signer: the recovered address is compared with _req.user (124) and _req.sponsor (126-132), both named in the request.
- Ruled out: Closed path: not closed: dormant at the block (checkerSigners and executorSigners are empty; execWithSig and execWithSigs need a registered signer), but the diamond's owner Safe (3-of-6) can add signers and the proxy owner can upgrade.
- Ruled out: Fixed gas (PQ-14): ECDSA.tryRecover calls ecrecover with the remaining gas (ECDSA.sol 173); no constant goes to the precompile.
- Ruled out: Checked later (PQ-15): the signature is checked in the same call that calls the target.
- Ruled out: Entry (PQ-21) or own exit (PQ-16): the relay registers nothing and holds no funds; whether a target accepts a direct call is open.
- Ruled out: The implementation 0x2ea7b5d4d94d57de8fbc88d09fa87288f6be7022 is its own row; this card is the proxy.
- Ruled out: Replay or sender gas limit (PQ-18): the dossier's replay record has no transaction of this address.
- Ruled out: Relay logs: two logs in blocks 15,187,084 and 15,187,177, both naming HelloWorld 0x16aaa06c.

### Questions

- Other targets that receive calls, and whether each accepts a direct call: the logs read name HelloWorld 0x16aaa06c.
- Whether the proxy relayed at other blocks: only those blocks and the last 10,000 were read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
