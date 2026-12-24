---
id: safe7702executor-ae2de80c-7702-own-key-only
format: 2
title: 'Safe7702Executor account cannot act on its own if it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xae2de80cfacc493c12885328edc30172dbdd05b5"
  name: Safe7702Executor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5#code
  proxy_of:
  copies: 176
  family: '0xee0ce4d4d60915eab40c698619c0aff9b04025861280e7bfff7a27b068d486a9'
  upgradeable:
  admin:
value:
  usd: 974
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: executed
checks:
- id: deleg
  code: '0xae2de80cfacc493c12885328edc30172dbdd05b5'
  is: delegation
  target: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0x86dd7fdd'
  for: [evidence-2, justification, what, whose]
- id: nonce
  nonce: '0xae2de80cfacc493c12885328edc30172dbdd05b5'
  is: 6
  says: 'the account''s transaction nonce is 6: a key holder has signed for it'
  for: [evidence-2, whose]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xae2de80cfacc493c12885328edc30172dbdd05b5']
  is: 0
  says: 'the account holds no ETH, 498 USDC and 476.7 USDT'
  for: [evidence-2, what]
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xae2de80cfacc493c12885328edc30172dbdd05b5']
  is: 498000000
  says: 'the account holds 498 USDC'
  for: [evidence-2, what]
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0xae2de80cfacc493c12885328edc30172dbdd05b5']
  is: 476700000
  says: 'the account holds 476.7 USDT'
  for: [evidence-2, what]
- id: name
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: Safe7702Executor.sol
  line: 11
  has: 'contract Safe7702Executor is EIP712, SignerEIP7702'
  says: 'the verified logic is Safe7702Executor'
  for: [name]
- id: own-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0xb82f4142000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000086dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003055e2210199ee05225142b58e82d4516887bafb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041aad4762b37d7a28d4648c1e8e44da2ae4992d76de0779500bf85e00bcae1249c13db4443e8a3666b8fbadc6c7ee3700891acae4a3fa6e3f0ac9935528a68998a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef010086dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'with this logic delegated at a stand-in account, a third party''s batch signed by that account''s own key goes through'
  for: [evidence-1, what, action, justification]
- id: other-run
  call: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  data: '0xb82f4142000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000086dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003055e2210199ee05225142b58e82d4516887bafb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165e25cbe040de3b8543475eb22a839753eedfdfec5860ee67b884cd6d4f8eeb71118f24e4ca5449c7785ef353fed8915279b4b92625a087b9d16d9efd23897931c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4fc0727bf38c5edfb4e629e6728e8582e6602b40'
  override:
    '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff':
      code: '0xef010086dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  reverts: true
  says: 'the same signed by another key reverts'
  for: [evidence-1, what, action, justification]
- id: sig-line
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: Safe7702Executor.sol
  line: 108
  has: 'if (!_rawSignatureValidation(digest, signature)) {'
  says: 'execute, the only entry that runs calls, reverts unless the signature passes'
  for: [evidence-1, what, action, justification]
- id: self-line
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: '@openzeppelin/contracts/utils/cryptography/signers/SignerEIP7702.sol'
  line: 23
  has: 'return address(this) == recovered && err == ECDSA.RecoverError.NoError;'
  says: 'the signature passes only when it recovers the account itself'
  for: [evidence-1, what, action, justification]
- id: deleg-line
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: Safe7702Executor.sol
  line: 193
  has: 'if (address(this).code.length != 23) {'
  says: 'execute first requires the account''s code to be a 23-byte delegation, so it refuses to run as real code'
  for: [notes]
- id: standin
  code: '0xebee91cf1683177782c48f84f9f8ba084ee7f9ff'
  is: empty
  says: 'the stand-in account of these runs has no code at the block; its key is a throwaway'
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [action, justification, what]
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for: [what]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a907-e76b-724e-b7ea-1fbb31537074, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute is the only entry that makes calls and needs a signature recovering address(this) (Safe7702Executor.sol:108, SignerEIP7702.sol:23); runs at 30M gas agree"
  claims: "a7f2cf27916101d1addc2604acdfceb3d5597f449d5e1cd097d469228f84a7a1"
related: []
---

## What happens

This account runs Safe7702Executor through an EIP-7702 delegation, which keeps working. The logic accepts only signatures that recover the account itself. As real code it could neither sign nor send, and what it holds would be locked.

## Evidence

- [The logic](https://etherscan.io/address/0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5#code) runs a batch only with a signature that recovers the account itself.
- [The account](https://etherscan.io/address/0xae2de80cfacc493c12885328edc30172dbdd05b5) delegates to this logic, has nonce 6 and holds no ETH, 498 USDC and 476.7 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Safe7702Executor 0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5 (verified). execute (Safe7702Executor.sol 69-150) is the only entry that makes calls. It checks the deadline, the named relayer, the implementation and the nonce, then reverts Unauthorized unless _rawSignatureValidation passes (line 108), which OpenZeppelin's SignerEIP7702 answers with recovered == address(this). There is no ERC-1271 entry, owner or stored key, and no direct path for the account itself.

As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Read in the verified source and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's.
- Ruled out: another authority: the logic's only storage is its nonce; the relayer is only named inside what the account signs.
- Second reader: execute also reverts NotDelegatedToSelf unless the account's code is exactly the delegation to this logic (line 75, 192-206), so as real code it fails before the signature is checked; the lock is the same.
- Etherscan has verified source for the delegate.
- Copies: 176 accounts delegate to 0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5 at block 26,700,000 (XATU code diffs, each read on the node); this card is on the one that holds the most.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: #5095: prepared as a candidate from the delegates in use that #3423's reading had skipped.
- 2026-12-24: #5172: second reader re-read the verified source, re-ran both signature runs at 30M gas, listed the accounts on the delegate at the block (Xatu code diffs, each read on the node) with their holdings; confirmed.
