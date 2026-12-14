---
id: contract-ddc6625f-signed-shortcut-lost
format: 2
title: Radcoin V2 holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddc6625feca10438857dd8660c021cd1088806fb'
  code: bytecode
  code_url: https://etherscan.io/address/0xddc6625feca10438857dd8660c021cd1088806fb#code
  proxy_of: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb840eb0fa03c21d52ef88e982919d0a9808a403a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: proxy-delegates
  source: '0xddc6625feca10438857dd8660c021cd1088806fb'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 56
  has: _delegate(_implementation());
  says: the address is a proxy that hands every call to its implementation
  for:
  - notes
- id: proxy-upgrade
  source: '0xddc6625feca10438857dd8660c021cd1088806fb'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin can replace the implementation
  for:
  - notes
- id: name
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  fn: name()(string)
  is: Radcoin V2
  says: the token's name on chain
  for:
  - what
- id: supply
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  fn: totalSupply()(uint256)
  is: '1187005038472245341044551'
  says: Radcoin V2 tokens exist at the block (about 1,187,005 at 18 decimals in the code), so the token has holders
  for:
  - what
  - whose
- id: permit-sel
  selector: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has an EIP-2612 permit
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit type (owner, spender, value, nonce, deadline)
  for:
  - what
- id: deadline
  bytecode: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  has: 5b42841015611a3e5760405162461bcd60e51b815260206004820152601760248201527f5045524d49545f444541444c494e455f45585049524544000000000000000000
  says: permit starts by requiring the deadline not to be before the block time, else PERMIT_DEADLINE_EXPIRED
  for:
  - what
- id: recover-gas
  bytecode: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  has: 6020604051602081039080840390855afa15
  says: the recovery call forwards all remaining gas (GAS then STATICCALL), no fixed amount
  for:
  - notes
- id: compare
  bytecode: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  has: 6001600160a01b03811615801590611b8c5750876001600160a01b0316816001600160a01b0316145b611bd85760405162461bcd60e51b815260206004820152600e60248201527f494e56414c49445f5349474e4552000000000000000000000000000000000000
  says: permit reverts INVALID_SIGNER unless the recovered address is non-zero and equals the owner argument
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-write
  bytecode: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  has: 5b6001600160a01b039081166000908152606a602090815260408083208a851680855290835292819020899055
  says: after that test permit stores the value as the recovered holder's allowance for the spender (slot 0x6a)
  for:
  - what
  - whose
- id: approve-sel
  selector: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-write
  bytecode: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  has: 5b336000818152606a602090815260408083206001600160a01b0387168085529252808320859055
  says: approve stores the caller's allowance for the spender in the same mapping (slot 0x6a), with no test before
    it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector, so a holder with real code is not asked another way
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of that selector that OpenZeppelin 5.6's SignatureChecker compiles to
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe18b697bc22f977d57170cb6c2de0d1855489944'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: domain
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x5c73258a5d008f96978e0b1c4bbe3aaede2bdf79dd5d5a22581d35b64c504856'
  says: the EIP-712 domain separator the signed permit of permit-good is built with
  for:
  - notes
- id: nonce-key1
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  fn: nonces(address)(uint256)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0'
  says: the permit nonce of the test key's address, used in the signed permit of permit-good
  for:
  - notes
- id: permit-good
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf60745abfc8d803e1199a11b1ba7e40a8b2d1667e460e06da9cf2fec5115eb476f360d0d8440ac33eb99b0a83d09e4e2afc72cace97ef9a3412120127dea5711'
  is: 0x
  says: a permit signed with ECDSA by the holder 0x7e5f…5bdf (private key 1) for its own address is accepted
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf60745abfc8d803e1199a11b1ba7e40a8b2d1667e460e06da9cf2fec5115eb476f360d0d8440ac33eb99b0a83d09e4e2afc72cace97ef9a3412120127dea5711'
  reverts_with: INVALID_SIGNER
  says: the same signature with 0x…dEaD named as holder reverts INVALID_SIGNER, so the recovered address must equal
    the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xddc6625feca10438857dd8660c021cd1088806fb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: any address can approve a spender by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ddc6625f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Radcoin V2 proxy with an unverified implementation, read from bytecode: permit accepts only the
    holder''s own ECDSA signature (no ERC-1271 selector, all gas forwarded) and reads no flag, pause or cap; approve
    by a direct call stays; a permit signed by a test key is accepted at the block, so the path is open. PQ-19 INFORMATIONAL,
    a candidate on bytecode evidence: a holder loses permit only by moving its own account to real code. Fix: tell
    holders to call approve directly. The stored claim signer is this address''s separate card. No correction by
    the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: permit accepts only the holder's own ECDSA signature (INVALID_SIGNER otherwise), approve is unconditional; no ERC-1271 selector; stated open; not the issue of the claim-signer card"
  claims: "7eea070a9d3e47330c3fcc2c835f8416e98eeffde5eed687d9feee1b75fd239c"
related: [contract-ddc6625f-rotate-signer-before-migrating]
---

## What happens

Radcoin V2 lets a holder approve a spender by signing a permit, checked with ECDSA against the holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The holder can still call approve directly. Permit is open at the block.

## Evidence

- [permit](https://etherscan.io/address/0xe18b697bc22f977d57170cb6c2de0d1855489944#code) accepts a holder's own ECDSA signature and reverts INVALID_SIGNER unless it recovers the holder named.
- [approve](https://etherscan.io/address/0xe18b697bc22f977d57170cb6c2de0d1855489944#code) stores the caller's allowance in the same mapping, with no signature and no condition.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin TransparentUpgradeableProxy; its implementation 0xe18b697bc22f977d57170cb6c2de0d1855489944 is unverified and was read from its bytecode: a solmate-style ERC-20 (allowances at slot 0x6a, nonces at 0x6d) with claim, fee and blacklist functions. permit (0xd505accf, body at 0x19ee) requires deadline >= block time (PERMIT_DEADLINE_EXPIRED), increments nonces[owner], hashes the standard Permit type with DOMAIN_SEPARATOR(), calls the ecrecover precompile with all remaining gas (GAS, STATICCALL at 0x1b45) and requires the result to be non-zero and equal to the owner argument (EQ at 0x1b8b, else INVALID_SIGNER). It then writes allowance[owner][spender] (SSTORE at 0x1c04) and logs Approval. From entry to that write the conditional jumps are the deadline, the precompile call's success and the signer test (0x19f6, 0x1b4c, 0x1b75, 0x1b90); no flag, pause, cap or blacklist is read. approve (0x095ea7b3, body at 0x0a50) writes allowance[caller][spender] in the same mapping with no condition. At the block a permit signed by test key 1 (0x7e5f…5bdf, nonce 0) over the on-chain DOMAIN_SEPARATOR is accepted; the same signature naming 0x…dEaD as owner reverts INVALID_SIGNER; approve from 0x…dEaD returns true. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits revert INVALID_SIGNER; approve stays open to it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the implementation's bytecode holds none of 0x1626ba7e, 0x0b135d3f and 0x20c13b0b, and permit calls only the precompile.
- Ruled out: a break with nobody migrating: the four STATICCALLs of the implementation (0x1055, 0x1b45, 0x1d88, 0x2983) each follow GAS; no constant gas amount.
- Ruled out: a closed or dormant path: permit reads no flag, pause, cap or blacklist, and a permit signed by a test key is accepted at the block.
- Ruled out: permit as the only way to approve: approve has no condition and returns true for an arbitrary caller at the block.
- Ruled out: a signature another party relies on later: a permit only sets the holder's own allowance, which the holder can reset with approve.
- Ruled out: an unused implementation: this address is the proxy; name() is Radcoin V2, the supply is above zero, and DOMAIN_SEPARATOR() is the EIP-712 domain of that name, version 1, chain 1, this address.
- Ruled out: the stored claim signer (claimRadcoinSigned): a separate issue with its own card, contract-ddc6625f-rotate-signer-before-migrating.
- Ruled out: copies and use: this added row's dossier lists none; the claim-signer card counts 2 addresses running this code, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
