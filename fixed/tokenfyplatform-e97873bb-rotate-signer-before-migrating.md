---
id: tokenfyplatform-e97873bb-rotate-signer-before-migrating
format: 2
title: Tokenfy platform stops creating projects if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe97873bb0e338ecf564b38b1bc7688b0479a82e1'
  name: TokenfyPlatform
  code: verified
  code_url: https://etherscan.io/address/0x4238666b30178f26acd3774d4c0b813402131775#code
  proxy_of: '0x4238666b30178f26acd3774d4c0b813402131775'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2088491ebf28d9cf0bab262a3a1adf1ee8029a2a'
value:
  usd: 722
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x4238666b30178f26acd3774d4c0b813402131775'
  file: contracts/TokenfyPlatform.sol
  line: 85
  has: return signerAddress == hash.recover(signature);
  says: the signature must recover to the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: create-eth
  source: '0x4238666b30178f26acd3774d4c0b813402131775'
  file: contracts/TokenfyPlatform.sol
  line: 45
  has: 'require(matchAddresSigner(hash, sig), "TokenfyPlatform: invalid signer");'
  says: createProjectETH requires the signer's signature
  for:
  - what
- id: create-tkn
  source: '0x4238666b30178f26acd3774d4c0b813402131775'
  file: contracts/TokenfyPlatform.sol
  line: 62
  has: 'require(matchAddresSigner(hash, sig), "TokenfyPlatform: invalid signer");'
  says: createProjectTKNFY requires the signer's signature
  for:
  - what
- id: ecrecover
  source: '0x4238666b30178f26acd3774d4c0b813402131775'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 79
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is ECDSA through the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x4238666b30178f26acd3774d4c0b813402131775'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x4238666b30178f26acd3774d4c0b813402131775'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: setter
  source: '0x4238666b30178f26acd3774d4c0b813402131775'
  file: contracts/TokenfyPlatform.sol
  lines:
  - 80
  - 82
  has: signerAddress = newAddress;
  says: setSigner, owner-only, replaces the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xe97873bb0e338ecf564b38b1bc7688b0479a82e1'
  fn: owner()(address)
  is: '0x269fb5d729ba03710c522b0b4644ca2414f72f79'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x269fb5d729ba03710c522b0b4644ca2414f72f79'
  is: 37
  says: the owner account has sent 37 transactions
  for:
  - action
  - evidence-3
- id: signer
  storage: '0xe97873bb0e338ecf564b38b1bc7688b0479a82e1'
  slot: '0x99'
  is: '0x8cc095deff0bf682340af904f849ad470b192a72'
  says: the stored signer key (signerAddress, slot 153) at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-code
  code: '0x8cc095deff0bf682340af904f849ad470b192a72'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - justification
- id: pay
  source: '0x4238666b30178f26acd3774d4c0b813402131775'
  file: contracts/TokenfyPlatform.sol
  line: 44
  has: 'require(msg.value == value, "TokenfyPlatform: wrong price");'
  says: the ETH it holds is the price creators pay for projects
  for:
  - whose
- id: withdraw
  source: '0x4238666b30178f26acd3774d4c0b813402131775'
  file: contracts/TokenfyPlatform.sol
  lines:
  - 88
  - 90
  has: payable(msg.sender).transfer(balance);
  says: only the owner withdraws the whole ETH balance
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe97873bb0e338ecf564b38b1bc7688b0479a82e1'
  is: '400000000000000000'
  says: the proxy holds 0.4 ETH
  for:
  - notes
- id: last
  tx: '0xed1d5a124e51c3a162f57c3be96500c25b438fd81846902971320eb9e93258aa'
  to: '0xe97873bb0e338ecf564b38b1bc7688b0479a82e1'
  ok: true
  says: a project creation through the proxy that succeeded
  for:
  - evidence-3
  - what
- id: signer-then
  storage: '0xe97873bb0e338ecf564b38b1bc7688b0479a82e1'
  slot: '0x99'
  at: 15444758
  is: '0x8cc095deff0bf682340af904f849ad470b192a72'
  says: the signer was the same one the block before its latest known creation
  for:
  - what
- id: owner-then
  storage: '0xe97873bb0e338ecf564b38b1bc7688b0479a82e1'
  slot: '0x33'
  at: 15444758
  is: '0x269fb5d729ba03710c522b0b4644ca2414f72f79'
  says: the owner was the same one then
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e97873bb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3/what: the card must state that the last project creation was in Aug 2022 (block 15,444,759)
    and nothing has called the contract since; the dormancy is not stated (the card was edited after this answer)'
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tokenfy platform (a proxy, the address in use for implementation 0x4238666b, removed earlier
    as never used alone): every new project needs an ECDSA signature from one stored signer key (no code); the live
    owner replaces it with setSigner. A migration notice (PQ-17), INFORMATIONAL. The 0.4 ETH is the operator''s.
    The refuter objected that the card did not say the contract is dormant: the reader added ''its latest known
    project creation is from August 2022'' with the refuter''s checks that signer and owner are the same then as
    at the block. It stays a notice because the live owner can restart it.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both create functions require signerAddress == hash.recover(sig) (TokenfyPlatform.sol:45,62,85); setSigner (80) is onlyOwner; no isValidSignature; signer and owner unchanged across 15.4M-26.4M."
  claims: "0f766fd55b32bba85aea688918318fae1e69bbe00b9c14a984f4082ca2eab53b"
related: []
---

## What happens

Every new project, paid in ETH or in the platform's token, needs an ECDSA signature from one stored signer key. If that signer's account takes real code, project creation stops until the owner sets another; an EIP-7702 delegation keeps working. Its latest known project creation is from August 2022.

## Evidence

- The [verified source](https://etherscan.io/address/0x4238666b30178f26acd3774d4c0b813402131775#code) compares the stored signer with an ECDSA recovery; only the owner can replace it with setSigner.
- The signer at the block is [0x8cc0…2a72](https://etherscan.io/address/0x8cc095deff0bf682340af904f849ad470b192a72), an account without code.
- Its [latest known project creation](https://etherscan.io/tx/0xed1d5a124e51c3a162f57c3be96500c25b438fd81846902971320eb9e93258aa) succeeded; the owner is an account that has sent transactions.

## Reviewer notes

### Mechanism

The proxy runs TokenfyPlatform (implementation 0x4238666b). createProjectETH (lines 37-52) and createProjectTKNFY (lines 54-70) both require matchAddresSigner (lines 45 and 62), which compares the stored signerAddress (slot 0x99) with ECDSA.recover of the hash (line 85); recover calls ecrecover with all gas (ECDSA.sol line 79). The hash must also bind the caller, id, type, currency and value (lines 46, 63). setSigner (lines 80-82) and setup (lines 31-35) replace the key, onlyOwner; the owner at the block is 0x269fb5d7, an account without code with 37 transactions. Under EIP-8151 a signer whose account has real code recovers nothing, so both create functions revert until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: neither isValidSignature selector is in the implementation's code; the only check is the recovery on line 85.
- Ruled out: direct-path: projects[id] is set only by the two create functions (lines 49, 67), both gated by the signature; no owner function creates a project.
- Ruled out: path-closed: the signer key is set and the owner is live, so the path is open; the signer account has sent no transaction (nonce 0), which a backend signing key need not do.
- Ruled out: fixed gas: OpenZeppelin's recover calls ecrecover with all remaining gas; nothing fails under EIP-8151 with nobody migrating.
- Ruled out: ETH exit: withdraw (lines 88-91) sends the whole balance to the owner with a 2,300-gas transfer; this is the owner's own direct call, not a signature, and the owner can transfer ownership before taking real code. Not part of this notice.
- Ruled out: other addresses: the implementation 0x4238666b30178f26acd3774d4c0b813402131775 is not used on its own (its own row); no other address running this code was found. The proxy admin 0x2088491e (owner 0x37726aa6, an account without code) can upgrade the proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
