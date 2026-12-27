---
id: singletonpaymasterv7-89314831-rotate-signer-before-migrating
format: 2
title: Paymaster signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  name: SingletonPaymasterV7
  code: verified
  code_url: https://etherscan.io/address/0x8931483188d5173b8eca07a38793a7dd9bb6143c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x445b964d55cfc911f5bbaf11ae19feffa272fde1'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner and remove the old one before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  file: src/SingletonPaymasterV7.sol
  line: 115
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: the paymaster signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  file: src/SingletonPaymasterV7.sol
  line: 117
  has: bool isSignatureValid = signers[recoveredSigner];
  says: only a stored signer is accepted
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  file: src/base/MultiSigner.sol
  lines:
  - 45
  - 53
  has: function addSigner(address _signer) public onlyOwner {
  says: the owner adds and removes signers
  for:
  - action
  - justification
  - what
- id: remove
  source: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  file: src/base/MultiSigner.sol
  line: 45
  has: function removeSigner(address _signer) public onlyOwner {
  says: the owner removes a signer
  for:
  - action
- id: owner
  call: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  fn: owner()(address)
  args: []
  is: '0x445b964d55cfc911f5bbaf11ae19feffa272fde1'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x445b964d55cfc911f5bbaf11ae19feffa272fde1'
  is: empty
  says: the owner is an account key (no real code)
  for:
  - action
- id: signer
  call: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  fn: signers(address)(bool)
  args:
  - '0xecbc06bd5e6ecebed60196e469b7559ffc584479'
  is: 'true'
  says: this address is a stored signer
  for:
  - what
- id: scode
  code: '0xecbc06bd5e6ecebed60196e469b7559ffc584479'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: deposit
  call: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  fn: getDeposit()(uint256)
  args: []
  is: '6585426120570480'
  says: the paymaster's EntryPoint deposit
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  is: '0'
  says: the paymaster holds no ETH
  for:
  - what
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x445b964d55cfc911f5bbaf11ae19feffa272fde1'
  is: []
  says: the owner can add a signer with a direct call
  for:
  - notes
- id: signer-remove-owner
  call: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  fn: removeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x445b964d55cfc911f5bbaf11ae19feffa272fde1'
  is: []
  says: the owner can remove a signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x8931483188d5173b8eca07a38793a7dd9bb6143c'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89314831, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paymaster signer must be rotated before its account takes real code. This paymaster sponsors user
    operations only when a stored signer signs them with ECDSA. If that signer''s account takes real code, sponsored
    operations fail until the owner adds another signer; an EIP-7702 delegation keeps working. It holds no ETH;
    its EntryPoint deposit is about 0.0066 ETH. Add a new signer with addSigner and remove the old one before the
    signer''s account takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter
    agreed.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "f837ea691024a66aa810f560b5c4eae4483253aa63eebaf5d9cc8dda14bebdbc"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: addSigner/removeSigner are onlyOwner, owner 0x445b964d succeeds by direct call, stranger refused (new checks ok); unfixed removed correctly"
  claims: "8eb2400401037ba35417d34b225220b95ae5a7998f916df282d14abd036178eb"
related: []
---

## What happens

This paymaster sponsors user operations only when a stored signer signs them with ECDSA. If that signer's account takes real code, sponsoring stops until the owner adds another signer: the recovery runs before any code of the signer. An EIP-7702 delegation keeps working.

## Evidence

- [_validateVerifyingMode](https://etherscan.io/address/0x8931483188d5173b8eca07a38793a7dd9bb6143c#code) recovers the paymaster signature with ECDSA and accepts it only from a stored signer.

## Reviewer notes

### Mechanism

validatePaymasterUserOp routes to _validateVerifyingMode or _validateERC20Mode (SingletonPaymasterV7.sol, lines 108-147). Both recover the signature with OpenZeppelin ECDSA (lines 115, 139) and set the failure bit unless signers[recovered] is true (lines 117, 141). The owner adds or removes signers with addSigner and removeSigner (MultiSigner.sol, lines 45-53). The contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the validation only looks up the recovered address (lines 115-117, 139-141).
- Ruled out: a break with nobody migrating: the recovery forwards all gas through OpenZeppelin ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census session's ruling on #5704 (AGENTS.md ruling 1 of 2026-12-23): a live owner replaces signers by a direct call behind onlyOwner; unfixed no-vouch removed.
