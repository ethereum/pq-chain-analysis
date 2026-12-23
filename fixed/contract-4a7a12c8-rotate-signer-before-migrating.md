---
id: contract-4a7a12c8-rotate-signer-before-migrating
format: 2
title: Wallet's second-factor key stops counting once its account has real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the second-factor key's account takes real code; the owner can turn that check off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  code: bytecode
  code_url: https://etherscan.io/address/0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b#code
  proxy_of: '0x51a468892c93988fc3bf8a24791ad6ddbe234c05'
  copies: 32
  family: 6f2c266f97cc4a1c5c0428ad4db6b2be
  upgradeable: 'yes'
  admin: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
value:
  usd: 12
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: proxycode
  bytecode: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  has: '60806040819052600454'
  says: the proxy's code starts by loading slot 4, the address it delegate-calls
  for:
  - proxy_of
- id: proxyslot
  storage: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  slot: '0x4'
  is: '0x51a468892c93988fc3bf8a24791ad6ddbe234c05'
  says: slot 4 of the proxy holds the wallet logic 0x51a4...4c05
  for:
  - proxy_of
- id: owner
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  fn: getOwner()(address)
  is: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
  says: the wallet's owner is 0xd4a1...3dc4
  for:
  - admin
  - whose
- id: ownereoa
  code: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
  is: empty
  says: the owner is an account without code
  for:
  - whose
- id: ownernonce
  nonce: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
  min: 1457
  says: 'the owner has sent at least 1,457 transactions: a live key'
  for:
  - notes
- id: agent
  storage: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  slot: '0x1'
  is: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  says: slot 1 holds the SecurityAgent 0xd356...3fd7
  for:
  - notes
- id: slot2
  storage: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  slot: '0x2'
  is: '0x01317d51383c5e96ddc160e800045661716e01359f'
  says: slot 2 holds the signer 0x317d...359f with the second-factor flag set and the compromised flag clear
  for:
  - what
- id: signernocode
  code: '0x317d51383c5e96ddc160e800045661716e01359f'
  is: empty
  says: the second-factor key has no code at the block
  for:
  - what
- id: nonce0
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  fn: getNonce()(uint256)
  is: 0
  says: 'the wallet''s action nonce is 0: execute has never run an action'
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  is: 6900000000000000
  says: the wallet holds 0.0069 ETH
  for:
  - evidence-3
  - whose
- id: onlyowner
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  data: '0x6e39c5080000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Caller must be vault owner
  says: execute refuses a caller other than the owner
  for:
  - admin
  - upgradeable
  - what
- id: nosig
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  data: '0x6e39c5080000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
  reverts_with: 'ECDSA: invalid signature'
  says: the owner's own execute reverts when the signature recovers no address, as it will for a signer with real
    code
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x51a468892c93988fc3bf8a24791ad6ddbe234c05'
  has: 60019060a0016020604051602081039080840390855afa
  says: the wallet logic calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: mfacheck
  bytecode: '0x51a468892c93988fc3bf8a24791ad6ddbe234c05'
  has: 5b60025474010000000000000000000000000000000000000000900460ff16156110a0576000610fc2858561
  says: execute reads the second-factor flag (slot 2, byte 20) and skips the recovery when it is clear
  for:
  - what
- id: compare
  bytecode: '0x51a468892c93988fc3bf8a24791ad6ddbe234c05'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff161461109e57
  says: execute compares the recovered address with the signer read from slot 2
  for:
  - evidence-1
  - what
- id: upgradesel
  selector: '0x51a468892c93988fc3bf8a24791ad6ddbe234c05'
  fn: updateImplementation(address)
  says: the wallet logic has updateImplementation
  for:
  - upgradeable
- id: upgradewrite
  bytecode: '0x51a468892c93988fc3bf8a24791ad6ddbe234c05'
  has: 5b600480547fffffffffffffffffffffffff00000000000000000000000000000000000000001673ffffffffffffffffffffffffffffffffffffffff8316908117909155
  says: updateImplementation writes the new address into slot 4, the proxy's implementation slot
  for:
  - admin
  - upgradeable
- id: mfaclear
  bytecode: '0x51a468892c93988fc3bf8a24791ad6ddbe234c05'
  has: 5b600280547fffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff169055
  says: 0x6bd400d5 clears the second-factor flag in slot 2
  for:
  - what
- id: mfaoff
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  data: '0x6bd400d5'
  from: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  is: 0x
  says: the SecurityAgent can clear the wallet's second-factor flag at the block
  for:
  - justification
  - what
- id: agentset
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  data: '0x900bf1fc000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  is: 0x
  says: the SecurityAgent can set a new owner and signer at the block
  for:
  - notes
- id: agentonly
  call: '0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  data: '0x900bf1fc000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
  reverts_with: Caller must be SecurityAgent
  says: only the SecurityAgent can set the signer, not the owner
  for:
  - notes
- id: ownerdisable
  call: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  data: '0xb8428f1e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  from: '0xd4a1dec441846fcc444dcdab7122f690370a3dc4'
  is: 0x
  says: the wallet's owner can make the SecurityAgent turn this wallet's second factor off at the block
  for:
  - evidence-2
  - justification
  - what
- id: saowner
  call: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  data: '0xb8428f1e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a7a12c8aa80897a9473d38b3053fa8b1c42e36b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Caller must be vault owner
  says: the same call from anyone but the wallet's owner reverts
  for:
  - evidence-2
  - what
- id: sacall
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 5b8073ffffffffffffffffffffffffffffffffffffffff16636bd400d5
  says: that SecurityAgent function calls 0x6bd400d5 on the wallet
  for:
  - evidence-2
- id: sa30
  bytecode: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  has: 5b600254604080517f69c1a712000000000000000000000000000000000000000000000000000000008152905162278d00
  says: it reads lastHeartbeat() from the contract in its slot 2 and compares with 30 days (0x278d00 seconds)
  for:
  - evidence-2
  - what
- id: saslot2
  storage: '0xd356bc40586c60fba897383834e3b8130cf53fd7'
  slot: '0x2'
  is: '0xaeb47565f56cc108d206560810f9e7266d9b2f41'
  says: the SecurityAgent's slot 2 holds 0xaeb4...2f41, whose heartbeat it reads
  for:
  - notes
- id: heartbeat
  call: '0xaeb47565f56cc108d206560810f9e7266d9b2f41'
  fn: lastHeartbeat()(uint256)
  is: 1715297699
  says: the last heartbeat is 1,715,297,699 (2024-05-09), long before the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a7a12c8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A slot-4 proxy of wallet logic 0x51a46889 whose owner''s calls need a second-factor ECDSA signature
    from 0x317d…359f. Moved from signer-upgrade-only (was LOW) to rotate-signer-before-migrating, INFORMATIONAL
    PQ-17: the SecurityAgent can set a new owner and signer or switch the check off, and the owner can switch it
    off through the SecurityAgent once its heartbeat is 30 days stale (last 2024-05-09). Holds 0.0069 ETH. Carries
    the card of the 31 proxies from factory 0x41383908 (one shared SecurityAgent) under the lead''s family rule.
    The refuter agreed; the action stays empty because who holds the key is unknown.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored second-factor key gates the owner's execute: node checks slot2, nosig, recover, compare, mfacheck hold, and ownerdisable/heartbeat show the owner can clear the check today"
  claims: "2ec2f4c348451ca304d0415e0fa3620fcb5486998562694314e414da87dd1b55"
related: []
---

## What happens

The wallet runs its owner's calls only with an ECDSA signature from a stored second-factor key. If that key's account takes real code, the owner's calls stop; an EIP-7702 delegation keeps working. The owner can turn this check off through the SecurityAgent, whose heartbeat stopped in May 2024.

## Evidence

- [Wallet logic](https://etherscan.io/address/0x51a468892c93988fc3bf8a24791ad6ddbe234c05#code) recovers the signer with all gas and reverts "ECDSA: invalid signature" when no address comes back.
- [SecurityAgent](https://etherscan.io/address/0xd356bc40586c60fba897383834e3b8130cf53fd7#code) lets the owner turn the second factor off 30 days after its last heartbeat.
- [This wallet](https://etherscan.io/address/0x4a7a12c8aa80897a9473d38b3053fa8b1c42e36b) holds 0.0069 ETH and has never run a call: its action nonce is 0.

## Reviewer notes

### Mechanism

The 209-byte proxy delegate-calls the address in its slot 4, 0x51a4...4c05 (unverified wallet logic). execute (0x6e39c508, a list of (value, data, nonce) actions and a signature) requires the caller to be the owner (slot 0), the vault not marked compromised (slot 2, byte 21), and, while the second-factor flag (slot 2, byte 20) is set, that ECDSA.recover of keccak(actions, this address, chain id) equals the signer in slot 2's low 20 bytes. The recovery calls precompile 1 with all gas; a zero result reverts "ECDSA: invalid signature". Each action must carry the current nonce (slot 3) and is a call to the wallet itself; withdrawEther, withdrawERC20/721/1155 and updateImplementation accept only the wallet itself as caller, so every asset move goes through execute. At the block the flag is set, the signer 0x317d...359f has no code, and the nonce is 0. The SecurityAgent (slot 1) can call 0x900bf1fc (new owner and signer) and 0x6bd400d5 (clears the flag). Its function 0xb8428f1e calls 0x6bd400d5 on wallets whose getOwner() is the caller, once 30 days (0x278d00) have passed since lastHeartbeat() of 0xaeb4...2f41, which reads 2024-05-09; a call from this owner succeeds at the block. With the flag cleared, execute skips the recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 32 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the wallet logic.
- Ruled out: A gas amount fixed in the code: the recovery forwards all gas (GAS before STATICCALL); the dossier lists no replays and no calls in the 90 days.
- Ruled out: Upgrade-only replacement, as the row claimed: the SecurityAgent can replace the signer (0x900bf1fc) or clear the check (0x6bd400d5), and both succeed when called from it at the block.
- Ruled out: A locked wallet: the owner, an account without code that has sent 1,457 transactions, can clear the check through the SecurityAgent today, then run execute without the second signature.
- Ruled out: The SecurityAgent's own signed recovery (0x9dcdf85b) and the 30 other proxies of the factory are other addresses; this card describes this wallet only.

### Questions

- Who holds the second-factor key 0x317d51383c5e96ddc160e800045661716e01359f (no code, nonce 0)? Without that, the card names no action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
