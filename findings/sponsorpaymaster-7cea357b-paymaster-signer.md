---
id: sponsorpaymaster-7cea357b-paymaster-signer
format: 2
title: SponsorPaymaster's gas deposit open to a quantum-forged ECDSA sponsor signature
status: confirmed
severity: LOW
justification: One exposed ECDSA key spends the deposit, but the owner can set an ERC-1271 contract signer, so LOW.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26632000
contract:
  address: "0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25"
  name: "SponsorPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25#code
  proxy_of: "0x26f77c6455518caf29a5414004c5a2ef441228b1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x225b9f5f182bb1bc3014f0dd313f7200bb3b0ca1"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Set verifyingSigner to a contract that checks a post-quantum signature through ERC-1271.
evidence_level: source
checks:
- id: checker
  source: '0x26f77c6455518caf29a5414004c5a2ef441228b1'
  file: 'src/paymaster/v1/permissioned/SponsorPaymaster.sol'
  line: 74
  has: 'if (!SignatureChecker.isValidSignatureNow(verifyingSigner, hash, signature)) {'
  says: 'the operation is sponsored only if the signature checks out for verifyingSigner'
  for: [what, evidence-1]
- id: ecdsa-first
  source: '0x26f77c6455518caf29a5414004c5a2ef441228b1'
  file: 'lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol'
  line: 25
  has: '(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);'
  says: 'the checker first recovers an ECDSA signer from the signature'
  for: [what, evidence-1]
- id: erc1271-fallback
  source: '0x26f77c6455518caf29a5414004c5a2ef441228b1'
  file: 'lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol'
  line: 28
  has: 'isValidERC1271SignatureNow(signer, hash, signature);'
  says: 'otherwise it asks the signer through ERC-1271 with the whole signature'
  for: [justification, action, evidence-2]
- id: setter
  source: '0x26f77c6455518caf29a5414004c5a2ef441228b1'
  file: 'src/paymaster/v1/permissioned/SponsorPaymaster.sol'
  line: 130
  has: 'function setVerifyingSigner(address _newVerifyingSigner) external onlyOwner whenNotPaused {'
  says: 'the owner replaces the signer'
  for: [justification, action, evidence-2]
- id: upgrade
  source: '0x26f77c6455518caf29a5414004c5a2ef441228b1'
  file: 'src/paymaster/BasePaymaster.sol'
  line: 37
  has: 'function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}'
  says: 'the owner authorizes UUPS upgrades'
  for: [notes, upgradeable]
- id: pausable
  source: '0x26f77c6455518caf29a5414004c5a2ef441228b1'
  file: 'src/paymaster/BasePaymaster.sol'
  line: 56
  has: 'external whenNotPaused override returns (bytes memory context, uint256 validationData) {'
  says: 'sponsorship stops while the owner has the paymaster paused'
  for: [notes]
- id: no-postop
  source: '0x26f77c6455518caf29a5414004c5a2ef441228b1'
  file: 'src/paymaster/v1/permissioned/SponsorPaymaster.sol'
  line: 81
  has: 'return ("", _packValidationData(false, validUntil, validAfter));'
  says: 'a sponsored operation returns no context, so no postOp runs'
  for: [notes]
- id: owner-key
  code: '0x225b9f5f182bb1bc3014f0dd313f7200bb3b0ca1'
  is: empty
  says: 'the owner is an account without code, presumed live'
  for: [notes]
- id: signer
  call: '0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25'
  fn: 'verifyingSigner()(address)'
  is: '0x102c7BB515AcE5c277bC7304BD0cfDA18887db55'
  says: 'the sponsor signer at the block'
  for: [what, notes]
- id: signer-code
  code: '0x102c7bb515ace5c277bc7304bd0cfda18887db55'
  is: empty
  says: 'the signer is an account without code, so only its ECDSA key counts'
  for: [what, notes]
- id: published-signer
  call: '0x0000000000000000000000000000000000000001'
  data: '0x88924502bb43040628b14e771e26e867c51cbb9d752636e242716410ed0d3329000000000000000000000000000000000000000000000000000000000000001b0a259359ee18e96c47b21beedb7d71ed375523debd8390e68be971ab1f52683d7dda5f30146448074c326e2a4f8f7d4d519ebbd20e6c9143ea8da689db976c25'
  is: '0x000000000000000000000000102c7bb515ace5c277bc7304bd0cfda18887db55'
  says: 'a sponsorship signature published in signature-tx recovers the signer, so its public key is known'
  for: [what, notes]
- id: signature-tx
  tx: '0x12cc56565998472516ce739d86c53e3cf235c1fb2f66e426b7062d4751c8725a'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: 'the handleOps transaction that carries that sponsorship succeeded'
  for: [notes]
- id: unpaused
  call: '0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25'
  fn: 'paused()(bool)'
  is: false
  says: 'sponsorship is not paused'
  for: [what, notes]
- id: entrypoint
  call: '0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25'
  fn: 'entryPoint()(address)'
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: 'the paymaster serves EntryPoint v0.6'
  for: [evidence-3, notes]
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: 'balanceOf(address)(uint256)'
  args: ['0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25']
  is: '6272349827511088637'
  says: 'the paymaster''s deposit at EntryPoint v0.6, which pays the gas of the operations it sponsors'
  for: [what, evidence-3, whose]
sources:
- who: "skylenet:T-01a27716-b077-7483-9bff-0e5a04b707b5"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 74 checks the signature with OpenZeppelin's SignatureChecker against verifyingSigner, a keyless account whose published signature recovers; the owner can replace the signer (line 130) with a contract that the checker asks through ERC-1271; the deposit reads 6.2723 ETH. No other card covers this address."
  claims: "728bd453e5e4abbef961eb15c9d8ecf5c61b3daddc34e6fd088b4f6ecfc7b62c"
related: [sponsorpaymaster-03df76c8-paymaster-signer]
---

## What happens

This ERC-4337 paymaster pays gas for a user operation that carries a sponsor signature from its one signer, an ECDSA key. The key has signed on chain, so a quantum attacker can derive it, sponsor its own operations, and spend the paymaster's deposit. The paymaster is live.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x26f77c6455518caf29a5414004c5a2ef441228b1#code) sponsors an operation only when the signature checks out for verifyingSigner, an account without code.
- [setVerifyingSigner](https://etherscan.io/address/0x26f77c6455518caf29a5414004c5a2ef441228b1#code) lets the owner set a contract signer, which the check then asks through ERC-1271.
- The paymaster's [deposit at EntryPoint v0.6](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) is 6.2723 ETH at the block, what a forged sponsorship can spend.

## Reviewer notes

### Mechanism

ERC-1967 proxy to SponsorPaymaster 0x26f77c6455518caf29a5414004c5a2ef441228b1 (UUPS, owner-gated upgrade, BasePaymaster line 37). _validatePaymasterUserOp hashes the operation, validity window, chain and paymaster (getHash) and calls SignatureChecker.isValidSignatureNow(verifyingSigner, ...) (line 74). OpenZeppelin 4.9's checker accepts an ECDSA recovery equal to the signer (line 25) and otherwise asks the signer through ERC-1271 with the full signature (line 28). EntryPoint v0.6 then charges the gas to the deposit. The signer 0x102c7BB515AcE5c277bC7304BD0cfDA18887db55 has no code, so only its ECDSA key counts. The owner 0x225b9f5f182bb1bc3014f0dd313f7200bb3b0ca1 can set a contract signer (line 130, when not paused) that verifies a post-quantum signature, one setting by one operator, which is the rating.

### Checks

- Found by ranking paymasters by EntryPoint.balanceOf at the block (issue 2727): the largest deposit with no PQ-4 card. It sponsored 7,276 operations at EntryPoint v0.6 between blocks 26,416,000 and 26,632,000 (Routescan UserOperationEvent logs).
- published-signer: signature-tx's handleOps input decoded, getHash called at block 26,631,993, EIP-191 digest and the 65-byte signature from paymasterAndData[84:] passed to ecrecover.
- Read for #2748: a sponsored operation returns no context (line 81), so a forged sponsorship spends only the deposit, as gas paid to the bundle's beneficiary. The owner, a key presumed live, can also pause validation (BasePaymaster line 56).
- Value: value.usd counts what the address holds; the deposit it can lose sits in the EntryPoint (check `deposit`), the owner's sponsorship money.
- Another proxy runs the same implementation, 0x67ac303fab3a9507ac48fd5b5ee176c4e39ae98c (0.43 ETH deposit at the block); not filed here.
- eth_getCode at block 26,632,000: 855 bytes
- EIP-1967 implementation slot at block 26,632,000: 0x26f77c6455518caf29a5414004c5a2ef441228b1
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,632,000: 0x225b9f5f182bb1bc3014f0dd313f7200bb3b0ca1
- Sourcify/Blockscout/Routescan for 0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x26f77c6455518caf29a5414004c5a2ef441228b1: verified, name SponsorPaymaster
- value at block 26,632,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26632000.
- 2026-12-15: confirmed for #2748: payout path read; LOW kept, as the owner can set an ERC-1271 signer.
