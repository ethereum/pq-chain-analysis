---
id: gmpayout-804d8b3c-rotate-signer-before-migrating
format: 2
title: 'GmPayout: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the signer moves its account to real code, and the owner can replace the signer first.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea"
  name: "GmPayout"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea#code
  proxy_of: "0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3bcc39a8df7001cd820b1b3baafe904ed2ae4174"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Replace the signer with rotateSigner before moving the current signer''s account to real code.'
evidence_level: source
checks:
- id: recover
  source: '0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a'
  file: contracts/newContractSafeShared.sol
  line: 323
  has: 'ECDSA.recover(ethHash'
  says: the payout signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: match
  source: '0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a'
  file: contracts/newContractSafeShared.sol
  line: 324
  has: 'recovered == signer,'
  says: the recovered address must be the stored signer
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pay
  source: '0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a'
  file: contracts/newContractSafeShared.sol
  line: 296
  has: 'safeTransfer(msg.sender, userAmount'
  says: the payout goes to the caller
  for:
  - what
  - notes
- id: setter
  source: '0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a'
  file: contracts/newContractSafeShared.sol
  line: 155
  has: 'function rotateSigner'
  says: rotateSigner replaces the signer
  for:
  - what
  - evidence-2
  - action
  - justification
  - notes
- id: recover-tokens
  source: '0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a'
  file: contracts/newContractSafeShared.sol
  line: 336
  has: 'function ownerRecoverTokens(address tokenAddress) external onlyOwner'
  says: the owner can take any token the contract holds
  for:
  - notes
- id: no-1271
  bytecode: '0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
  - evidence-1
  - notes
- id: no-1271-legacy
  bytecode: '0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
  - evidence-1
  - notes
- id: signer
  call: '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea'
  fn: getSigner()(address)
  is: '0xf57ed9dd8653890abc15a330fef77ac54269fede'
  says: the signer at the block is 0xf57ed9dd
  for:
  - what
  - evidence-1
  - action
  - notes
- id: signer-code
  code: '0xf57ed9dd8653890abc15a330fef77ac54269fede'
  is: empty
  says: the signer is an account without code
  for:
  - justification
  - action
  - notes
- id: rotate
  call: '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea'
  data: '0x1d06f6950000000000000000000000000000000000000000000000000000000000000abc'
  from: '0x3bcc39a8df7001cd820b1b3baafe904ed2ae4174'
  is: 0x
  says: the owner can replace the signer at the block
  for:
  - evidence-2
  - action
  - justification
  - notes
- id: rotate-other
  call: '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea'
  data: '0x1d06f6950000000000000000000000000000000000000000000000000000000000000abc'
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: another account cannot
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0x3bcc39a8df7001cd820b1b3baafe904ed2ae4174'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - notes
- id: pay-short
  call: '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea'
  data: '0xcd1e4fc7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000036162630000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000361626300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e53fc79865517b89906e25aedaa2f763c57fb0c1decd4320f5add3320f21e4743285f40c97dbde6940bee5993fb15d2d5c81174b42bc8588f19f467dc55996ab1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000001546aa98c2e54be441b9f1dea78eb7f91e7a40f66'
  reverts_with: 'GmPayout: insufficient balance'
  says: 'with a test key put in the signer slot, a payout that key signed reverts for want of tokens'
  for:
  - what
  - evidence-3
  - notes
- id: pay-funded
  call: '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea'
  data: '0xcd1e4fc7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000036162630000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000361626300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e53fc79865517b89906e25aedaa2f763c57fb0c1decd4320f5add3320f21e4743285f40c97dbde6940bee5993fb15d2d5c81174b42bc8588f19f467dc55996ab1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000001546aa98c2e54be441b9f1dea78eb7f91e7a40f66'
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x94f2d14b3bdb7b68855a9c91b6475a4b6ba25296e8a7289b5c1ee60b9e7b27d9': '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
  is: 0x
  says: 'with the same test key as signer and USDC in the contract, that payout goes through'
  for:
  - what
  - evidence-3
  - notes
- id: pay-refused
  call: '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea'
  data: '0xcd1e4fc7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000036162630000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000361626300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000071b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000001546aa98c2e54be441b9f1dea78eb7f91e7a40f66'
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x94f2d14b3bdb7b68855a9c91b6475a4b6ba25296e8a7289b5c1ee60b9e7b27d9': '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
  reverts_with: '0xf645eedf'
  says: 'a signature that recovers nobody is refused with ECDSAInvalidSignature, test signer and USDC in place'
  for:
  - what
  - justification
  - notes
- id: pay-real-signer
  call: '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea'
  data: '0xcd1e4fc7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000036162630000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000361626300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e53fc79865517b89906e25aedaa2f763c57fb0c1decd4320f5add3320f21e4743285f40c97dbde6940bee5993fb15d2d5c81174b42bc8588f19f467dc55996ab1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x94f2d14b3bdb7b68855a9c91b6475a4b6ba25296e8a7289b5c1ee60b9e7b27d9': '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
  reverts_with: 'GmPayout: invalid signature'
  says: 'with the stored signer left in place and USDC in the contract, the test key''s payout is refused'
  for:
  - what
  - evidence-1
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea'
  is: 0
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a7da-45ff-7268-902b-2a4d84337715, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (newContractSafeShared.sol:323-324) accepts only the stored signer; rotateSigner (155) is onlyOwner and runs for the owner; replays: test key pays, stored signer refuses"
  claims: "123af2b2a7b37ce97d6f9a5b6055c8988b119f2209b1f50f7744f2d36ef56273"
related: []
---

## What happens

GmPayout pays tokens to a caller that brings a payout signed by its stored signer. If that signer's account takes real code, its signatures are refused; an EIP-7702 delegation keeps working. The owner can replace the signer. It holds no priced token, so payouts wait until it is sent one.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a#code) recovers the signature with ECDSA and accepts only the stored signer; the code never asks that account.
- [rotateSigner](https://etherscan.io/address/0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a#code) replaces the signer; only the owner can call it.
- [The contract](https://etherscan.io/address/0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea), with a test key as signer, refuses that key's payout for want of USDC, and pays it once it holds USDC.

## Reviewer notes

### Mechanism

executePayout checks the status flag, the expiry and the amounts, recovers the signer from a message of the payout id, amount, caller and expiry, requires it to equal the stored signer, then requires the contract's own token balance to cover the amount and pays the caller, less a flat fee. The path is live at the block: the status flag is on, as the funded replay shows. Under EIP-8151 the recovery returns nothing for an account with real code, and ECDSA.recover reverts on it. The user named in the signed message sends the payout and receives it; if the signer migrates unprepared, those users wait. The owner 0x3bcc39a8, an account without code, replaces the signer by a direct call behind onlyOwner, and can take out any token the contract holds, so nothing is locked.

### Checks

- eth_getCode at block 26,660,000: 170 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: 0x3bcc39a8df7001cd820b1b3baafe904ed2ae4174
- the verified source of 0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a can upgrade: _authorizeUpgrade in GmPayout does not always revert
- Etherscan for 0x804d8b3cab2db3b48d12e140f0d5654f689cf2ea: verified, name ERC1967Proxy
- Etherscan for 0xd59a50ea1929bd90253c2a0c515d3a7d54f7804a: verified, name GmPayout
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0

- Replayed with a test key's address in the signer slot (slot 0) and payouts that key signed: today the payout reverts for want of the token, and with USDC in the contract it pays. A signature from which ecrecover recovers nobody, as it would for a signer with real code, is refused with ECDSAInvalidSignature(). With the stored signer left in place and USDC in the contract, the test key's payout is refused with "invalid signature". All four give the same result at 30M gas; the test signatures recover to the test key over the contract's message.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4825: the review row was removed partly because the payout reverted for want of funds; replayed with funds it pays, so it is filed as a candidate.
- 2026-12-23: #4825: the lead ruled that this address isn't a retired copy: it still pays what is sent to it on its signer's signature.
- 2026-12-23: the three payout replays rewritten: a test key as signer, set in storage, in place of an override of the ecrecover precompile, which the node did not apply every time.
- 2026-12-24: second reading: confirmed; added the stored-signer replay and the owner's token recovery, and dropped a line on past payouts that no check backed.
