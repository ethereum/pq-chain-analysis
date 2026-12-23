---
id: swapexecutor-b3619b30-rotate-signer-before-migrating
format: 2
title: SwapExecutor's authorizer key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The authorizer's ECDSA signature stops counting if its account takes real code; governance can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  name: SwapExecutor
  project: stake-dao
  code: verified
  code_url: https://etherscan.io/address/0xb3619b30910df374965a6169082d2597a1cf15dc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 369
impact: liveness
action: Replace the authorizer with setAuthorizer before the authorizer's account takes real code.
evidence_level: source
checks:
- id: sigcheck
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: src/executor-guard/SwapExecutor.sol
  lines:
  - 235
  - 238
  has: SignatureChecker.isValidSignatureNow(currentAuthorizer
  says: the request is checked against the authorizer read from storage, and a failed check reverts
  for:
  - evidence-1
  - justification
  - what
- id: onlyallmight
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: src/executor-guard/SwapExecutor.sol
  lines:
  - 146
  - 149
  has: onlyAllMight
  says: swap runs only when the AllMight contract calls it
  for:
  - evidence-1
- id: setter
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: src/executor-guard/SwapExecutor.sol
  lines:
  - 116
  - 118
  has: authorizer = _authorizer;
  says: setAuthorizer writes a new authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlygov
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: src/executor-guard/Governed.sol
  lines:
  - 27
  - 29
  has: if (msg.sender != governance) revert GOVERNANCE();
  says: only the governance address can call setAuthorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: governance
  call: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  fn: governance()(address)
  is: '0xB0552b6860CE5C0202976Db056b5e3Cc4f9CC765'
  says: the governance that can replace the authorizer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: govcode
  code: '0xb0552b6860ce5c0202976db056b5e3cc4f9cc765'
  is: contract
  bytes: 171
  says: governance is a contract, so the replacement is a governance action, not one key's call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorizer
  call: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  fn: authorizer()(address)
  is: '0x2468Fd5868dA9219b50c8d57bB4edba4097Bd20A'
  says: the stored authorizer at the block
  for:
  - evidence-3
- id: authorizercode
  code: '0x2468fd5868da9219b50c8d57bb4edba4097bd20a'
  is: empty
  bytes: 0
  says: 'the authorizer is an account with no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: authorizernonce
  nonce: '0x2468fd5868da9219b50c8d57bb4edba4097bd20a'
  is: 921
  says: the authorizer's account has sent transactions, so it is live
  for:
  - evidence-3
- id: ecdsa
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery goes through the ecrecover precompile
  for:
  - justification
  - what
- id: zero
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 140
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an error, not a match
  for:
  - what
- id: erc1271
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 26
  - 28
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: after the ECDSA step the contract also asks the signer through ERC-1271
  for:
  - justification
  - what
- id: erc1271call
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 43
  - 45
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: the account is asked with the ERC-1271 isValidSignature call
  for:
  - what
- id: magic
  bytecode: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  has: 1626ba7e
  says: the ERC-1271 isValidSignature selector is in the runtime code
  for:
  - notes
- id: revert
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: src/executor-guard/SwapExecutor.sol
  line: 238
  has: revert INVALID_SIGNATURE();
  says: a request whose signature does not check reverts
  for:
  - evidence-1
  - what
- id: paused
  call: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: lane
  call: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  fn: lanes(bytes32)(address,address,address,uint64,bool)
  args:
  - '0xa1dd06cd262440de20e69c019ff16a2b24aa8a786ad045c8a9a122fc6872146c'
  is:
  - '0x1fE537BD59A221854a53a5B7a81585B572787fce'
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '0xCa94395469a88E9cAC0D5E5e308910E298270d30'
  - 1
  - true
  says: a custody lane is configured and enabled at the block
  for:
  - what
- id: executed
  call: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  fn: executed(bytes32)(bool)
  args:
  - '0xe4d8f3aa1ab6869a78d5cde085d70941e9339405f7553da5eb23c7f6649d84d8'
  is: true
  says: the operation id of a real swap request is marked executed at the block
  for:
  - notes
- id: swaptx
  tx: '0x01861f6032404eae5ff4b91152dfdc3a363463652647ba317816b65b7ef215ff'
  to: '0x067e4F59F6Bd026897D771Fa430CA261d7C35205'
  ok: true
  says: the transaction that carried that request succeeded
  for:
  - notes
- id: replay
  replay: '0x1626851b56f1857db26897e04437d0439998901ccee4138ab3356319829e4697'
  run: eip8151
  ok: true
  says: the study's replay of a real swap succeeds under EIP-8151 alone
  for:
  - notes
- id: team
  source: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  file: src/executor-guard/SwapExecutor.sol
  line: 16
  has: '@author Stake DAO'
  says: the verified source names Stake DAO as the author
  for:
  - project
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: legacy1271
  bytecode: '0xb3619b30910df374965a6169082d2597a1cf15dc'
  has: 20c13b0b
  absent: true
  says: the code does not ask the legacy isValidSignature(bytes,bytes) form
  for:
  - notes
- id: govversion
  call: '0xb0552b6860ce5c0202976db056b5e3cc4f9cc765'
  fn: VERSION()(string)
  is: 1.3.0
  says: governance answers the version of the multisig logic it runs
  for:
  - notes
- id: govthreshold
  call: '0xb0552b6860ce5c0202976db056b5e3cc4f9cc765'
  fn: getThreshold()(uint256)
  is: 3
  says: three signatures are needed to act through governance
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b3619b30, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SwapExecutor (Stake DAO), verified, no proxy, holds nothing. swap is onlyAllMight and validates the
    request with SignatureChecker.isValidSignatureNow against the stored authorizer (SwapExecutor.sol 235-238),
    which setAuthorizer replaces under onlyGovernance; governance is a Safe 1.3.0 proxy with threshold 3 at 0xB055...c765,
    and the authorizer 0x2468...d20A is an EOA with nonce 921. SignatureChecker is OpenZeppelin 4.9.0: ECDSA first,
    ERC-1271 only when it does not match, so a key whose new code does not answer ERC-1271 loses the path (LESSONS
    2026-12-09). PQ-17, INFORMATIONAL, liveness: the key holder rotates before its account takes real code. Live,
    not dormant: not paused, lane 0xa1dd... enabled, a real swap emitted Swapped in block 26,344,908, and the EIP-8151
    replay of a real swap succeeds (nothing fails with nobody migrating). project stake-dao from the source''s @author
    Stake DAO. Refuter re-read the setter, the Safe, the key, the replay and every absence and agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swap validates the request with OpenZeppelin 4.9.0 SignatureChecker against the stored authorizer (SwapExecutor.sol 235-238), which setAuthorizer replaces under governance, so a key whose account takes real code loses the path unless its new code answers ERC-1271."
  claims: "51506c77b4c5905c64231f18d22be21cf9d527a4cbce81bee26d531f4e497b05"
related: []
---

## What happens

Swaps from Stake DAO custody lanes need a request signed by the authorizer kept in storage. If that account takes real code its signature stops recovering, and swaps revert unless the new code answers ERC-1271. Governance can replace the key first. An EIP-7702 delegation keeps working.

## Evidence

- [swap](https://etherscan.io/address/0xb3619b30910df374965a6169082d2597a1cf15dc#code) checks each request with SignatureChecker against the authorizer kept in storage, and reverts without a valid signature.
- [setAuthorizer](https://etherscan.io/address/0xb3619b30910df374965a6169082d2597a1cf15dc#code) lets governance replace the authorizer; governance is [0xB055…C765](https://etherscan.io/address/0xb0552b6860ce5c0202976db056b5e3cc4f9cc765), a contract.
- The authorizer is [0x2468…d20A](https://etherscan.io/address/0x2468fd5868da9219b50c8d57bb4edba4097bd20a), an account with no code that has sent 921 transactions.

## Reviewer notes

### Mechanism

swap (src/executor-guard/SwapExecutor.sol 146-163) is onlyAllMight (106-109, 149) and reverts when paused (152). _validate (221-240) checks the lane, router, epoch and deadline, then reads the authorizer from storage (235) and calls SignatureChecker.isValidSignatureNow(authorizer, digest, signature) (237), reverting INVALID_SIGNATURE on failure (238). SignatureChecker (24-29) recovers with ECDSA (ECDSA.sol 139, the ecrecover precompile) and then asks the signer through ERC-1271 (43-48), with the final selector only: 0x1626ba7e is in the code and the legacy 0x20c13b0b is not; the digest covers the operation, the lane and its revision (242-261). setAuthorizer (116-120) is onlyGovernance (Governed.sol 27-29); governance at the block is 0xB055…C765, a contract that answers VERSION 1.3.0 and getThreshold 3 (three signatures to act). The authorizer is 0x2468…d20A, an account with no code that has sent 921 transactions; the study traced 158 recoveries in its two-week window and all recovered it. Under EIP-8151 the ECDSA step returns no address for an account with real code, so a signature counts only if the new code answers ERC-1271; an EIP-7702 delegation still recovers. The lane 0xa1dd… used by transaction 0x0186… (block 26,344,908) is enabled, that request's operation id is marked executed, and the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path that keeps an authorizer with real code working: the code does ask a signer with code through ERC-1271 (SignatureChecker.sol 26-28 and 43-48), so the loss is conditional on the new code not answering; the card says so instead of claiming swaps always stop.
- Ruled out: a signature checked again later by another party (a voucher, a channel state): the request is checked in the call that executes the swap, so this is a notice, not a rated finding.
- Ruled out: a direct path for the authorizer: swap is onlyAllMight and every request needs its signature (146-149, 235-238), so the authorizer cannot make a swap itself.
- Ruled out: the path being closed or dormant: paused is false, the lane used by a recent swap is enabled, and that request's operation id is marked executed at the block.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover with all the gas and the code fixes no amount; the study's replay of a real swap succeeds under EIP-8151 alone.
- Ruled out: the authorizer unset or dead: authorizer() returns 0x2468…d20A, an account with no code that has sent 921 transactions.
- Ruled out: another address running this code: the family holds this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
