---
id: contract-9f42a800-fixed-signer
format: 2
title: 'Custodian''s vault users lose unlocks if two of its fixed signers take code'
status: confirmed
severity: CRITICAL
justification: 'Anyone submits the signers'' signatures; signers with code cannot vouch there, and the set has no setter.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f42a800c80c18646a9e9e475e6451196e16888e'
  code: decompiled
  code_url: code/0x8d063c670c8bbb934e7275ad68627a24357d7bcc409365b52ac404499a3dd90c.sol
  copies: 3
  family: ef2d21577eb11b13fdb59c4c11cfb08f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33
impact: funds-locked
unfixed: third-party
action: Move the vault funds to a custodian with a replaceable signer set before two of the three signers take real
  code.
evidence_level: executed
checks:
- id: dispatch
  bytecode: '0x9f42a800c80c18646a9e9e475e6451196e16888e'
  has: 6080604052600436106100955763ffffffff60e060020a6000350416631d972d41811461009a5780633b3d5b88146100cf5780635badbe4c146101015780639c36e14114610128578063a5ee79d31461013d578063a706a2e214610157578063c6dbdf6114610182578063c8ccaebc146101b3578063d4ecba4f146101c8578063da4b667214610226578063ea21d12d14610254575b
  says: 'the full dispatcher: eleven selectors, none a signer setter'
  for:
  - evidence-3
  - justification
  - what
- id: signerset
  call: '0x9f42a800c80c18646a9e9e475e6451196e16888e'
  fn: signerSet(address)(bool)
  args:
  - '0x7f669bfc0e8e58d7725428974e5d96d1aee59969'
  is: true
  says: a signer stored at construction is still in the set today
  for:
  - action
  - evidence-3
  - justification
  - what
- id: recoverfail
  replay: '0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6'
  run: eip8151_signer_code
  ok: false
  says: the real completeUnlock call fails when a signer's account has real code
  for:
  - evidence-1
  - what
- id: recoverdeleg
  replay: '0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6'
  run: eip8151_signer_delegated
  ok: true
  says: the same call still succeeds when the signer holds an EIP-7702 delegation
  for:
  - evidence-1
  - what
- id: vaultcust
  call: '0xd69b0089d9ca950640f5dc9931a41a5965f00303'
  fn: custodian()(address)
  is: '0x9f42a800c80c18646a9e9e475e6451196e16888e'
  says: the vault names this contract as its sole custodian
  for:
  - evidence-2
- id: vaultbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd69b0089d9ca950640f5dc9931a41a5965f00303'
  is: '10547439379024408991564'
  says: the vault holds 10,547.4 ETH at the block
  for:
  - evidence-2
- id: no-caller
  bytecode: '0x9f42a800c80c18646a9e9e475e6451196e16888e'
  has: '5b600087815260026020526040812080546001820154600160a060020a036401000000008204169060e060020a0284808315156102bc57600080fd5b600160a060020a0384166000908152600360209081526040808320600160e060020a0319871684529091529020546002870154116102f957600080fd5b60018e8e8e8e604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af1158015610370573d6000803e3d6000fd5b505060408051601f190151600160a060020a03811660009081526001602052919091205490935060ff16151590506103a757600080fd5b60018e8b8b8b604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af115801561041e573d6000803e3d6000fd5b505060408051601f190151600160a060020a03811660009081526001602052919091205490925060ff161515905061045557600080fd5b600160a060020a03828116908216141561046e57600080fd5b600486015460ff168015610489575060055486600301544203105b156104e6577f3799203e067f005a6c8f34114ec2a3c13028f7059ad4e15694497a8428eddfc06005548760030154018f6040518083815260200182600019166000191681526020019250505060405180910390a1600096506107ce565b60045486600301544203101561054e577f3799203e067f005a6c8f34114ec2a3c13028f7059ad4e15694497a8428eddfc06004548760030154018f6040518083815260200182600019166000191681526020019250505060405180910390a1600096506107ce565b60003031111561057657604051'
  says: 'completeUnlock''s body from 0x281 to 0x55b holds no CALLER opcode, so it checks no sender'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Custodian (Gemini-Custodian layout; 3 copies, 34 calls in 90 days): completeUnlock
    recovers two ECDSA signatures against a set of three signers fixed at construction, no setter; it releases funds
    from vault 0xd69b0089 (10,547 ETH), which names it as sole custodian. Locks once two of the three signers take
    real code. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter objected that nothing on chain shows the ETH is
    users''; the reader set whose to not established.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The signing key is fixed, or replaced only by the same keys' signatures, and the affected users send the transaction themselves (the payout pays the caller, or the entry takes any caller, backed by the card's checks). Under the amended text that is the third-party case: the users who lose send, and the key's account runs no code there to vouch. It stays a migration notice at INFORMATIONAL."
  claims: "b25ef1e5cfc189f7c3dc59c2e80e05522d1c4fecc91ddcc43e4ca489ea99a50b"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 7 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "8ca46b67fd0ee3b9578858049d75d5000087a1fc32b3655a55ca973bbb650b0c"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 7 checks and header facts re-ran ok, no other card covers this issue; the signer set is written by no function and the custodian has no upgrade path: CRITICAL by R3/R4."
  claims: "8ca46b67fd0ee3b9578858049d75d5000087a1fc32b3655a55ca973bbb650b0c"
related: []
---

## What happens

completeUnlock, which anyone may send, recovers two ECDSA signatures and checks each against three signers fixed at construction, with no setter. If two of the three signers' accounts take real code, they recover nothing in that transaction, so the vault's 10,547 ETH lock.

## Evidence

- A [real completeUnlock call](https://etherscan.io/tx/0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6) fails once a signer's account has real code, and still succeeds with a delegation.
- The [custodian releases the vault](https://etherscan.io/address/0xd69b0089d9ca950640f5dc9931a41a5965f00303), which holds 10,547 ETH.
- [signerSet(address)](https://etherscan.io/address/0x9f42a800c80c18646a9e9e475e6451196e16888e#code) is a view; no function writes it.

## Reviewer notes

### Mechanism

Disassembled runtime, no verified source. completeUnlock (selector 0x3b3d5b88) parses two (v, r, s) signatures from its arguments, recovers each with the ecrecover precompile, and checks the recovered address against storage_map_c[addr] (the 'signerSet' mapping, slot 1) for both, requiring they are set and distinct (around offsets 0x41e-0x4ba); it also checks the request's time lock has elapsed before paying out. The dispatcher lists eleven selectors (0x1d972d41 signerSet, 0x3b3d5b88 completeUnlock, 0x9c36e141/0xc8ccaebc the two time-lock views, 0xa5ee79d3/0xa706a2e2/0xea21d12d/0xd4ecba4f/0xda4b6672 request bookkeeping, 0x5badbe4c/0xc6dbdf61 unresolved); none of them stores into slot 1. The three signers (0x7f669bfc…, 0xcf81afeb…, 0x2bdb56ed…) were set as constructor arguments and signerSet(addr) returns true for exactly those three today; all three are accounts with no code. completeUnlock is called by a separate 'primary' relayer (0x4c2f150f…, nonce 69382), which submits the signatures but is not itself one of the three signers: once any two signers move to real code, no valid pair of recoverable signatures remains and the vault's release function can never succeed again. The vault (0xd69b0089…) names this contract as its sole custodian and has no other ETH exit; its balance is 10,547.4 ETH at the block. Amended text: completeUnlock checks no caller (no-caller, bytes 0x281-0x55b), so the vault's users can submit; the signers' code never runs there to vouch, and nothing replaces them.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a setter for the signer set: decompiled.sol's only reference to storage_map_c (signerSet) is the view function; the dispatcher's eleven selectors cover every entry point and none writes it.
- Ruled out: an upgrade path for the custodian: no proxy slot, no upgrade function at this address (tool facts: not a proxy, upgradeable: no).
- Ruled out: the vault's own code offering another exit: it names this contract as custodian and its release functions are gated by that, per the already-filed card's reading; no function here changes that.
- Ruled out: the address 0x46b1f7ff… recovered once in the long-run trace: signerSet(0x46b1f7ff…) is false today and it is not among the constructor's three signers, so it is a mis-signed or unrelated recovery, not a fourth signer.
- Ruled out: a fault usable today: none found; the design needs two live signers, which is the case now.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
