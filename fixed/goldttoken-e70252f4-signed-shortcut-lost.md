---
id: goldttoken-e70252f4-signed-shortcut-lost
format: 2
title: GOLDT holders lose signed delegation when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Migration notice: the signed path dies only when a holder moves that account to real code; nothing
  is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  name: GoldtToken
  code: bytecode
  code_url: https://etherscan.io/address/0xe70252f4bc0b476d2fb70a7b8a67705daaad5990#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa021de578f70f2ad877ee84db920b12c198c545e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders who delegate by signature to delegate by a direct call before moving their account to real
  code.
evidence_level: executed
checks:
- id: code
  code: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  is: contract
  bytes: 9111
  says: the address is a 9,111-byte contract; this is the code every other check runs
  for:
  - notes
- id: name
  call: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: name()(string)
  is: GoldtToken
  says: the token's name, from its own storage at the block
  for:
  - name
- id: symbol
  call: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: symbol()(string)
  is: GOLDT
  says: the token's symbol, so GOLDT names this token's holders
  for:
  - notes
- id: supply
  call: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: totalSupply()(uint256)
  is: '256870162583333333333333050'
  says: 'the token has live supply: holders exist for the delegation paths'
  for:
  - notes
- id: domhash
  call: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: DOMAIN_TYPEHASH()(bytes32)
  is: '0x8cad95687ba82c2ce50e74f7b754645e5117c3a5bec8151c0726d5857980a866'
  says: 'the EIP-712 domain the contract exposes: name, chainId and verifyingContract, without a version'
  for:
  - notes
- id: dsig-sel
  selector: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the signed delegation function exists at this address
  for:
  - what
- id: del-sel
  selector: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: delegate(address)
  says: the direct delegation function exists at this address
  for:
  - action
  - evidence-2
  - what
- id: typehash
  bytecode: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  has: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: the signed structure is Delegation(address delegatee,uint256 nonce,uint256 expiry)
  for:
  - notes
- id: deltopic
  bytecode: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  has: '0x3134e8a2e6d97e929a7e54011ea5485d7d196dd5f0ba4d4ef95803e8e3fc257f'
  says: the code emits DelegateChanged, the delegation move's event
  for:
  - notes
- id: recovery-gas
  bytecode: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  has: '0x60019261024280840193601f198301929081900390910190855afa'
  says: the single ecrecover call pushes the precompile address 0x01 and passes the remaining gas (GAS opcode),
    not a fixed amount
  for:
  - notes
- id: erc1271a
  bytecode: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  has: '0x1626ba7e'
  absent: true
  says: 'the final ERC-1271 selector is absent: accounts with code are never asked through it'
  for:
  - notes
- id: erc1271b
  bytecode: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - notes
- id: sig-ok
  call: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 9999999999
  - 27
  - '0x030cda3d8ad946f0bf0df3cec5d6e0613b264fa392bff5be3ad0ee98bbc955b3'
  - '0x6c8a693bcc09f898bbdb36cd2118596d2ddb4eaa72a10b8f0b87d85140e98183'
  is: 0x
  says: 'a valid EIP-712 delegation signature from a fresh key executes the whole path at the pinned block: recovery,
    nonce, delegation move'
  for:
  - evidence-1
  - what
- id: nonce-revert
  call: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 9999999999
  - 27
  - '0x030cda3d8ad946f0bf0df3cec5d6e0613b264fa392bff5be3ad0ee98bbc955b3'
  - '0x6c8a693bcc09f898bbdb36cd2118596d2ddb4eaa72a10b8f0b87d85140e98183'
  reverts_with: 'GOLDT::delegateBySig: invalid nonce'
  says: 'the signature is bound to the signer''s own stored nonce: the wrong count is rejected'
  for:
  - evidence-1
- id: zero-revert
  call: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 9999999999
  - 27
  - '0xfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'GOLDT::delegateBySig: invalid signature'
  says: a recovery that comes back as the zero address is rejected - the gate that fails under EIP-8151 for a signer
    whose account has real code
  for:
  - evidence-1
  - justification
  - what
- id: expired-revert
  call: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 1000
  - 27
  - '0x32d60bf31d64e6a88723a2011d8303141f7ce9bb0d8150047634c538f1dbe955'
  - '0x0b560f426ff6ae50994d3247f726868b1568c3747012ebda41ef29c3196b850b'
  reverts_with: 'GOLDT::delegateBySig: signature expired'
  says: 'the third gate is read too: a signature past its expiry is rejected'
  for:
  - notes
- id: del-ok
  call: '0xe70252f4bc0b476d2fb70a7b8a67705daaad5990'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x8f7756505ce6ca5c624de6d76d7b44d92ec3354f'
  is: 0x
  says: 'a direct delegate call from a fresh key passes: the same act needs no signature'
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e70252f4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — GoldTToken: delegateBySig recovers with one all-gas staticcall to
    the precompile (no fixed gas), rejects a zero recovery, checks the nonce and delegates the recovered signer,
    so a holder whose account takes real code loses the gasless delegation while direct delegate from CALLER keeps
    working and an EIP-7702 delegation keeps recovering; both ERC-1271 selectors are absent from the disassembled
    9,111-byte code with no EXTCODESIZE and no outbound contract calls, so a code signer is never asked another
    way; executed at block 26438999 a valid signature passes, zero-recovery and wrong-nonce reverts match the card''s
    exact error strings, the address holds 0 ETH and the code is unverified so the card rests on bytecode and executed
    calls; confirmed INFORMATIONAL PQ-19 migration notice. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice on unverified code, correctly held at bytecode evidence: the delegateBySig path is fully read from the runtime (EIP-712 domain and Delegation typehash in code, one all-gas precompile call, three gates) and executed at the block \u2014 a valid signature moves the delegation, wrong nonce, zero recovery (the gate EIP-8151 forces for signers with real code) and expired signature each revert with the card's exact strings, and a direct delegate passes; both ERC-1271 selectors are absent from bytecode. value.usd is 0 (GOLDT unpriced) so whose may stay empty; the name header fact carries its check. A migration notice is INFORMATIONAL."
  claims: "811be4833a47fb81791709afedb258aa0faa8458f97574cb43bea2638284d978"
related: []
---

## What happens

GOLDT holders delegate voting power by an ECDSA signature or a direct call; the holder picks the delegatee either way. A holder whose account takes real code loses the signed path: the recovery returns zero and the call reverts; a direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xe70252f4bc0b476d2fb70a7b8a67705daaad5990#code) recovers the signer with ecrecover, rejects a zero recovery, and requires the signer's stored nonce.
- [delegate](https://etherscan.io/address/0xe70252f4bc0b476d2fb70a7b8a67705daaad5990#code) moves the caller's own delegation the same way; an executed direct call from a fresh key passes.

## Reviewer notes

### Mechanism

delegateBySig (selector 0xc3cda520) rebuilds an EIP-712 digest: domain = keccak256(abi.encode(DOMAIN_TYPEHASH, keccak256(name), chainId, address(this))), where the domain typehash is the constant the DOMAIN_TYPEHASH getter returns (EIP712Domain(string name,uint256 chainId,address verifyingContract)), the name comes from storage, and the chain id comes from the CHAINID opcode; struct = keccak256(abi.encode(DELEGATION_TYPEHASH, delegatee, nonce, expiry)) with the Delegation(address delegatee,uint256 nonce,uint256 expiry) constant in the code; digest = keccak256(0x1901 || domain || struct). One call goes to the ecrecover precompile at 0x01 - the only external call in the 9,111-byte runtime code - taking all remaining gas (GAS opcode), then three gates: the recovered address must be nonzero ("GOLDT::delegateBySig: invalid signature"), the passed nonce must equal the signer's stored count in the nonces mapping ("invalid nonce"), and the expiry must not have passed ("signature expired"). The tail sets the signer's delegation (delegates mapping) to the delegatee, emits DelegateChanged, and writes the signer's checkpoint. delegate(address) (0x5c19a95c) runs the same routine for msg.sender with no other gate. Judged from the runtime bytecode (no verified source); the executed calls ran this address's own code and state at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the runtime code holds neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b, and it makes no external call except the ecrecover precompile, so there is no way to ask an account's own code.
- Ruled out: A fixed gas amount at the recovery: the precompile call takes all remaining gas (GAS opcode), so nothing fails with nobody migrating.
- Ruled out: A stored signer set or allowlist: a delegation signature from a fresh, unprivileged key executes, so the recovered holder is the only party the path depends on.
- Ruled out: A gate on the direct path: an executed direct call from a fresh key passes, so the direct alternative takes no signature and no right.
- Ruled out: A template match to other code: the executed calls ran this address's own state, and the passing signature was over a domain naming this address and this token's name.
- Ruled out: A closed or disabled path: the signed delegation executes at the pinned block, so the path is live.
- Ruled out: A replay of a real failing transaction: the dossier lists no replay for this contract, and the break needs a holder's account to take real code first.
- Ruled out: Unused code or copies: the address is a token with live supply, one call reached it in the 90 days to the block, and the dossier lists no copies and no proxies behind it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
