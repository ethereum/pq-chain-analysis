---
id: contract-7870fc5d-rotate-signer-before-migrating
format: 2
title: Campaign payouts stop if their signer's account moves to real code unreplaced
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  code: bytecode
  code_url: https://etherscan.io/address/0x7870fc5dba3251295077970b6e1425da62a8cdf9#code
  copies: 2
  family: d46c5c658d253b96bd3d01c108c24a25
  upgradeable: 'no'
  admin: '0xf06c396b15437e0e6932a52329f62fd9761a46b1'
value:
  usd: 189
  whose: users
  basis: held
activity:
  txs_90d: 103
impact: liveness
action: Install a new signer with updateSigner from the owner key before the current signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: verify
  bytecode: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  has: 5b600154604080516020601f85018190048102820181019092528381526000926001600160a01b03169161143b918791879087908190840183828082843760009201919091525061199e92505050565b6001600160a01b0316149050
  says: _verify loads slot 1 (the signer) and returns whether it equals the address recovered from the hash and
    signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  has: 600060018686868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the recovery staticcalls precompile 1 with (hash, v, r, s) and all remaining gas
  for:
  - evidence-1
  - what
- id: c-withdraw
  bytecode: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  has: 5b6108bc6108b5856107d1565b84846113ec56
  says: withdraw hashes the withdrawal and jumps to _verify
  for:
  - evidence-1
  - what
- id: c-claim
  bytecode: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  has: 5b610cf2610ceb87878787611750565b83836113ec56
  says: claim hashes the claim and jumps to _verify
  for:
  - evidence-1
  - what
- id: c-activate
  bytecode: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  has: 5b61154f610ceb8733888888611a1e56
  says: activateCampaign hashes the activation with msg.sender and goes through the same _verify tail
  for:
  - evidence-1
  - what
- id: c-admin
  bytecode: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  has: 80546110c8906108b590889088906001600160a01b03168861191b56
  says: updateCampaignAdmin hashes the change with the stored admin and goes through the withdraw's _verify tail
  for:
  - evidence-1
  - what
- id: rotate
  bytecode: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  has: 5b60005461010090046001600160a01b03163314611335576040805162461bcd60e51b815260206004820152600d60248201526c2737ba103a34329037bbb732b960991b604482015290519081900360640190fd5b6001600160a01b038116611382576040805162461bcd60e51b815260206004820152600f60248201526e496e76616c6964206164647265737360881b604482015290519081900360640190fd5b600154604080516001600160a01b039283168152918316602083015280517f142ba39ee143f11e1a51cc85866a494f266fbed38c65c26a69d6b9ef733363ea9281900390910190a1600180546001600160a01b0319166001600160a01b039290921691909117905556
  says: updateSigner requires msg.sender to be the owner ('Not the owner'), rejects the zero address and writes
    the new signer to slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-sel
  selector: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  fn: updateSigner(address)
  says: updateSigner is an external function of the contract
  for:
  - evidence-2
- id: signer
  call: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  fn: signer()(address)
  is: '0xc638b660694688c559d67016f4cd58d408aba306'
  says: the signer at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-slot
  storage: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  slot: '0x1'
  is: '0xc638b660694688c559d67016f4cd58d408aba306'
  says: slot 1, which _verify reads, holds the signer
  for:
  - evidence-2
- id: signer-eoa
  code: '0xc638b660694688c559d67016f4cd58d408aba306'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: owner
  call: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  fn: owner()(address)
  is: '0xf06c396b15437e0e6932a52329f62fd9761a46b1'
  says: the owner that can call updateSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xf06c396b15437e0e6932a52329f62fd9761a46b1'
  is: empty
  says: the owner is an account without code, so it can send the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xf06c396b15437e0e6932a52329f62fd9761a46b1'
  is: 1
  says: the owner has sent one transaction
  for:
  - evidence-2
- id: paused
  call: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: no1271
  selector: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: no1271-legacy
  selector: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
- id: claims
  logs: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  topic: '0x696bec55de004721c0e8130fa713a515ed6fa7c872dab1a0f6b1b724e625cbc3'
  from: 26290589
  to: 26290589
  count: 14
  says: claim emitted its event, which follows the signer check, 14 times in block 26,290,589
  for:
  - evidence-3
- id: claims-tx
  tx: '0x3a6316e1e63d8eb8798efeb2b98ec1b37272538a940e1f007b02cea7d778b80a'
  to: '0xcA11bde05977b3631167028862bE2a173976CA11'
  ok: true
  says: the Multicall3 transaction that carried those claims succeeded
  for:
  - evidence-3
- id: deposit
  bytecode: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  has: 6001600160a01b038716333084611a9b56
  says: activateCampaign pulls the campaign tokens from msg.sender into the contract (transferFrom helper at 0x1a9b)
  for:
  - whose
- id: campaign
  call: '0x7870fc5dba3251295077970b6e1425da62a8cdf9'
  fn: campaignConfigs(uint256)(address,address,uint256,uint256,uint256)
  args:
  - 319816
  is:
  - '0x4948784dce07c3a4ead637551a73be0e40c36b37'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 50000000
  - 10
  - 10
  says: a campaign paid in block 26,290,589 has an admin other than the owner and the signer, funding it in USDC
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7870fc5d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified campaign contract: withdraw, claim, updateCampaignAdmin and activateCampaign all go
    through _verify, which compares the ECDSA-recovered address with the signer in slot 1; only the live owner can
    call updateSigner. Holds 150 USDC; claims in block 26,290,589 came through Multicall3. INFORMATIONAL PQ-17 migration
    notice; candidate; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: _verify compares slot-1 signer with ecrecover in all four paths, no ERC-1271 selector, owner EOA can call updateSigner, 14 claims in block 26,290,589"
  claims: "84f5a9a1428b5660787eb1d0aa8d6231626221c31ee6839642c921e90477795f"
related: []
---

## What happens

This campaign payout contract accepts claims, withdrawals, activations and admin changes only with an ECDSA signature from one stored signer. If that signer's account takes real code, all four stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x7870fc5dba3251295077970b6e1425da62a8cdf9#code): withdraw, claim, activateCampaign and updateCampaignAdmin compare the recovered address with the stored signer.
- [updateSigner](https://etherscan.io/address/0x7870fc5dba3251295077970b6e1425da62a8cdf9#code) lets the owner, a plain account (0xf06c…46b1), replace the signer 0xc638…a306, a plain account too.
- [14 claims](https://etherscan.io/tx/0x3a6316e1e63d8eb8798efeb2b98ec1b37272538a940e1f007b02cea7d778b80a) passed the signer check in block 26,290,589; at the block the contract is not paused.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. _verify(hash, sig) (public, at 0x13ec) loads slot 1, the signer, and returns signer == ECDSA.recover(hash, sig); the recovery is OpenZeppelin's (length 65, s and v checks) and staticcalls precompile 1 with all remaining gas. withdraw (0x830) hashes _hashWithdraw(id) and requires _verify; claim (0xc35) hashes _hashClaim and requires _verify, then pays the claimant from the campaign and emits the claim event; activateCampaign (0x144f) builds an EIP-712 digest including msg.sender and requires _verify (shared tail at 0xceb), then pulls the campaign tokens from the caller with transferFrom; updateCampaignAdmin (0xf90) requires msg.sender to be the campaign admin and then _verify (tail at 0x8b5). Each failure reverts with 'Invalid signature'. updateSigner (0x12e1) requires msg.sender == owner (slot 0, above the paused byte), rejects the zero address and writes slot 1. updateOwner and updatePaused are owner-only too; claim and activateCampaign also require not paused. The receive path forwards ETH to the owner. At the block: signer 0xc638b660694688c559d67016f4cd58d408aba306 (no code, nonce 0), owner 0xf06c396b15437e0e6932a52329f62fd9761a46b1 (no code, nonce 1), paused false. 14 claims succeeded through Multicall3 in block 26,290,589.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code; the single EXTCODESIZE belongs to the token-call helper ('Address: call to non-contract'), not to the signature path.
- Ruled out: a gas amount fixed in the code: the recovery staticcalls precompile 1 with all remaining gas, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: the owner moving to real code: owner functions compare msg.sender, not a recovered address, so the owner can still rotate the signer.
- Ruled out: a replay: the dossier lists no replays for this code family; the second address with this code was not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
