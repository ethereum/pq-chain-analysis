---
id: contract-c25ee4ab-signer-key
format: 2
title: "One forged role key signs away this vault's USDC"
status: candidate
severity: LOW
justification: "One forged key signs the vault's USDC away; the scheme's owner can revoke that key's role with one call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xc25ee4ab32e412a4c0972dce8e093bddae6d14ce"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc25ee4ab32e412a4c0972dce8e093bddae6d14ce#code
  proxy_of: "0x62c9e5e52351e02635f48072fa20c03bb650f787"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x52f580d26b400ede91b1bcb11343a994a8158cf0"
value:
  usd: 2091
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Revoke the signing role from ECDSA keys, and upgrade the vault to check post-quantum signatures."
evidence_level: executed
checks:
- id: impl
  storage: "0xc25ee4ab32e412a4c0972dce8e093bddae6d14ce"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000062c9e5e52351e02635f48072fa20c03bb650f787"
  says: "the vault runs this code"
  for: [proxy_of, notes]
- id: answers
  selector: "0x62c9e5e52351e02635f48072fa20c03bb650f787"
  fn: isValidSignature(bytes32,bytes)
  says: "the code answers whether a message is signed"
  for: [what, evidence-1]
- id: recover
  bytecode: "0x62c9e5e52351e02635f48072fa20c03bb650f787"
  has: "0390855afa"
  says: "the signer is recovered by the ecrecover precompile"
  for: [what, evidence-1]
- id: scheme
  call: "0xc25ee4ab32e412a4c0972dce8e093bddae6d14ce"
  fn: securitySchemeAddress()(address)
  is: "0x0618275ceadd535c315eba326a8cde50aa1f3382"
  says: "the vault's security scheme"
  for: [what, evidence-1]
- id: role
  call: "0x0618275ceadd535c315eba326a8cde50aa1f3382"
  data: "0x918ab028000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a452000000000000000000000000000000000000000000000000000000000000000000"
  is: "0xc9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901"
  says: "0x93125078 holds a role for the whole scheme"
  for: [what, evidence-3]
- id: may-sign
  call: "0x0618275ceadd535c315eba326a8cde50aa1f3382"
  data: "0x0250e65ec9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901000000000000000000000000c25ee4ab32e412a4c0972dce8e093bddae6d14ce1626ba7e00000000000000000000000000000000000000000000000000000000000000000000000000000000c25ee4ab32e412a4c0972dce8e093bddae6d14ce"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "that role may pass this vault's signature check"
  for: [what, justification]
- id: key-code
  code: "0x931250786dfd106b1e63c7fd8f0d854876a45200"
  is: empty
  says: "the role holder is a plain key"
  for: [what]
- id: scheme-owner
  call: "0x0618275ceadd535c315eba326a8cde50aa1f3382"
  fn: owner()(address)
  is: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  says: "the scheme's owner"
  for: [evidence-3]
- id: revoke
  call: "0x0618275ceadd535c315eba326a8cde50aa1f3382"
  data: "0x79b9123ac9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a45200"
  from: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  is: "0x"
  says: "the owner can revoke the role"
  for: [evidence-3, justification, action]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xc25ee4ab32e412a4c0972dce8e093bddae6d14ce"]
  is: 2091348219
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  data: "0x00000000"
  override:
    "0x828f86bc497849043d6ddfc9a72ec3aee18f15df":
      code: "0x62000064620000a75f395f5f620000645f5f730618275ceadd535c315eba326a8cde50aa1f33825af162000035573d5f5f3e3d5ffd5b620001646200010b5f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006b573d5f5f3e3d5ffd5b620000246200026f5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a2573d5f5f3e3d5ffd5b60205ff3d1801851c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c90100000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91acf092995000000000000000000000000c25ee4ab32e412a4c0972dce8e093bddae6d14ce00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000007ca770fb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e7f18ed75d42675dd65a7d04955f9d3c53978a23b80b12e8ebfacc183df46fc46fa61446836eb2bdb94525821d5c2add990cb8d0e3d74a099e2af49ea2439eda1b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  is: "0x000000000000000000000000000000000000000000000000000000007ca770fb"
  says: "after a test key gets the same role, its one signature moves the vault's whole USDC to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  data: "0x00000000"
  override:
    "0x828f86bc497849043d6ddfc9a72ec3aee18f15df":
      code: "0x62000064620000a75f395f5f620000645f5f730618275ceadd535c315eba326a8cde50aa1f33825af162000035573d5f5f3e3d5ffd5b620001646200010b5f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006b573d5f5f3e3d5ffd5b620000246200026f5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a2573d5f5f3e3d5ffd5b60205ff3d1801851c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c90100000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91acf092995000000000000000000000000c25ee4ab32e412a4c0972dce8e093bddae6d14ce00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000007ca770fb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004198b27bea05216427baa0f8d15025742928a023fb5516a0b6e5a8eccdeff6a31d33a097166e7afb67197fcd434364c90e57d46d92f37189e7389b28f3c22352a81c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "another key's signature is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  data: "0x00000000"
  override:
    "0x828f86bc497849043d6ddfc9a72ec3aee18f15df":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf092995000000000000000000000000c25ee4ab32e412a4c0972dce8e093bddae6d14ce00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000007ca770fb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e7f18ed75d42675dd65a7d04955f9d3c53978a23b80b12e8ebfacc183df46fc46fa61446836eb2bdb94525821d5c2add990cb8d0e3d74a099e2af49ea2439eda1b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key registered, the same transfer is refused"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-c25ee4ab-rotate-signer-before-migrating]
---

## What happens

This vault tells other contracts whether a message is signed for it. It says yes when ECDSA recovers an account with a signing role in the vault's security scheme. A quantum attacker who recovers such a key signs the vault's USDC over to itself.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x62c9e5e52351e02635f48072fa20c03bb650f787#code) recovers the signer with ECDSA and asks the security scheme for its role.
- In a simulation, a test key with that role signs one transfer that moves all 2,091 USDC of [the vault](https://etherscan.io/address/0xc25ee4ab32e412a4c0972dce8e093bddae6d14ce) to the attacker; another key is refused.
- The scheme's [owner](https://etherscan.io/address/0x828f86bc497849043d6ddfc9a72ec3aee18f15df) can revoke the role from [the key that holds it](https://etherscan.io/address/0x931250786dfd106b1e63c7fd8f0d854876a45200).

## Reviewer notes

### Mechanism

USDC's own transfer by signature asks a contract holder's isValidSignature, and pays when it says yes. Any account can submit it. The key 0x93125078 holds a role that covers every vault of the scheme and may pass this check.

In the simulation the scheme's owner gives the same role to a test key first, which then plays the recovered key. The owner is one account; revoking the role stops the signatures at once, one known operator changing a setting: LOW. The vault `0xfff71b0b…` runs under the same scheme and has the same entry.

### Checks

- eth_getCode at block 26,732,540: 2,001 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x62c9e5e52351e02635f48072fa20c03bb650f787
- EIP-1967 admin slot at block 26,732,540: 0x52f580d26b400ede91b1bcb11343a994a8158cf0
- Sourcify and Etherscan (a Similar Match only) for 0xc25ee4ab32e412a4c0972dce8e093bddae6d14ce: not verified; Etherscan shows only a Similar Match of 0x059dfa181f344924ae236abe6e892006040652d2, a lead
- Sourcify and Etherscan for 0x62c9e5e52351e02635f48072fa20c03bb650f787: not verified
- value at block 26,732,540: 0.00 ETH + 1 priced token = $2,091
- The rating follows the split proposed to the census on #209 on 2026-12-29.

### Questions

Whose money is it? The scheme covers many vaults of the same code; whether they hold the operator's money or customers' is not shown on chain.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
