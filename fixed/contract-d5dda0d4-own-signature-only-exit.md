---
id: contract-d5dda0d4-own-signature-only-exit
format: 2
title: 'Ethena minting: a benefactor with real code needs a delegated signer to mint'
status: candidate
severity: INFORMATIONAL
justification: Its own signature fails once it migrates; it can name an EOA signer first by a direct setDelegatedSigner
  call.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9'
  name: "EthenaMinting"
  code: verified
  code_url: https://etherscan.io/address/0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9#code
  copies: 5
  family: 45e87dd774993c3308e1ba3236e06938
  upgradeable: 'no'
  admin: '0x9a073d235a8d2c37854da6f6a8f075c916debe06'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell benefactors to name a delegated signer with setDelegatedSigner before moving their accounts to real
  code.
evidence_level: bytecode
checks:
- id: sig-own
  call: '0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9'
  data: '0x402a8d37000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041180600739a0d8a3ae28beee5551bc15bdda19146d8561f5534ddad72887595ec4f457d618b09a441d73b5bb25cb15dcf3c1318f76bf820809ddfde4372b484cb1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001fd46c1d5e9dcdfd9dd4c04788a3fda9a8a84ac222887d0501a61559785b73bdb'
  says: an order whose benefactor signed it is accepted by verifyOrder
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: sig-other
  call: '0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9'
  data: '0x402a8d37000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041ca14ff0f27f5c7043b2d902de5ca19ed3c84a6bd08deafb28c89505f379211bb5fc884c2bfe4f66725723669a3b8f3a7195db5d51abd59706f9d1ad12dafc9251c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same key signing an order for another benefactor is rejected
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: delegate-set
  bytecode: '0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9'
  has: 73ffffffffffffffffffffffffffffffffffffffff16600090815260096020526040902080547fffffffffffffffffffffffff0000000000000000000000000000000000000000163317905556
  says: setDelegatedSigner(x) stores the caller (the benefactor) under the given address x (mapping slot 9), making
    x its delegated signer
  for:
  - action
  - evidence-2
  - justification
- id: delegate-read
  bytecode: '0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9'
  has: 73ffffffffffffffffffffffffffffffffffffffff82811660009081526009602052604090205481169116145b610ed0576040517f8baa579f
  says: verifyOrder accepts a recovered signer whose slot-9 entry names the order's benefactor, else reverts InvalidSignature
  for:
  - justification
  - what
- id: mint-role
  call: '0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9'
  data: '0xd48c03e5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041180600739a0d8a3ae28beee5551bc15bdda19146d8561f5534ddad72887595ec4f457d618b09a441d73b5bb25cb15dcf3c1318f76bf820809ddfde4372b484cb1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'AccessControl: account 0x3333333333333333333333333333333333333333 is missing role 0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: only a MINTER_ROLE holder can submit a mint
  for:
  - what
- id: no-1271
  bytecode: '0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d5dda0d4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 needs the benefactor''s own direct mint/redeem; none exists, setDelegatedSigner
    names another signer (not the same act), so PQ-16 (recovered address == benefactor named in the order, own funds);
    justification: a direct setDelegatedSigner call does not restore the benefactor''s own signature; it lets a
    different EOA key sign for it; evidence-2: the caller stored is the benefactor (delegator), and the address
    given is the signer; the wording inverts the roles (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified EthenaMinting build: MINTER_ROLE and REDEEMER_ROLE holders mint or redeem for a benefactor
    only when the EIP-712 order''s ECDSA signer is the benefactor or a signer it delegated (slot 9), no ERC-1271.
    Moved signed-shortcut-lost LOW -> own-signature-only-exit INFORMATIONAL PQ-16: the recovered address is the
    benefactor named in the order; a benefactor with real code can still name an EOA signer by a direct setDelegatedSigner
    call, which the action says. Looks like a test deployment never retired (its USDe has about 1,581 supply; holds
    no ETH). Candidate: who holds the roles (logs). Reader corrections from the refuter: pattern PQ-16, not PQ-19
    (naming a signer is not a mint or redeem); the delegation checks'' wording and evidence-2 now say the caller
    is the benefactor and the given address its signer.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder accepted the benefactor's own signature and reverted 0x8baa579f for another benefactor (eth_calls); delegate read/write in bytecode; no 1626ba7e; mint is role-gated"
  claims: "f283205f203d8de8838601d57bdb275ec8e533039d6eac19a2e82c1ea262e0f8"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the benefactor's own-signature check with its delegated-signer mapping, the rejection for another benefactor and the minter-role gate are checked at the block"
  claims: "2c241bad09f8548d34fd711008d7f45f1f7025060aa85273767f1fac19b9781d"
related: []
---

## What happens

Minter and redeemer role holders mint or redeem USDe for a benefactor whose ECDSA signature recovers to it or to the signer it delegated. A benefactor whose account takes real code loses its own signature; an EIP-7702 delegation keeps working. The contract holds no ETH.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9#code) accepts an order signed by its benefactor and rejects one signed by another key.
- The [bytecode](https://etherscan.io/address/0xd5dda0d43b169a2cbf26406fd816f308dea4d3c9#code) lets a benefactor name its delegated signer by a direct call.

## Reviewer notes

### Mechanism

Bytecode of an EthenaMinting build (selectors mint, redeem, verifyOrder, setDelegatedSigner, delegatedSigner, ecr, getRsv). verifyOrder hashes the order with EIP-712, recovers the signer with ecrecover, and requires it to equal order.benefactor or to be an address whose slot-9 entry names the benefactor (bytes at offset 3723); otherwise it reverts with InvalidSignature (0x8baa579f). mint and redeem are gated by MINTER_ROLE / REDEEMER_ROLE and call verifyOrder. setDelegatedSigner(x) writes the caller into x's slot-9 entry (bytes at 1195-1271), so the caller (the benefactor) delegates to x, so a benefactor that has real code can still name an EOA delegate by a direct call; the delegate's ECDSA signature then counts. The benefactor itself cannot mint or redeem directly: only role holders submit. Constants: PUSH20 only 0xeeee...eeee (native-token marker) and the 0xff..ff mask; no stored key is compared with the recovered address. Owner 0x9a07...be06 is an EOA (no code) with nonce 242 and holds the default admin role. usde() points to 0x0116...692f, a token named USDe with about 1,581 supply, not Ethena's main USDe. Pattern (reader): PQ-16, not PQ-19: the recovered address is the benefactor named in the order, and naming a delegated signer is not a mint or redeem by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e and legacy 0x20c13b0b are absent from the bytecode.
- Ruled out: a stored or constant signer (PQ-17): the recovered address is compared only with the order's benefactor and the benefactor's own delegate.
- Ruled out: retirement: maxMintPerBlock and maxRedeemPerBlock are 100,000e18 at the block, so mint and redeem are not disabled.

### Questions

- Which accounts hold MINTER_ROLE and REDEEMER_ROLE at the block needs the RoleGranted logs; the card does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
