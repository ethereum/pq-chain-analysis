---
id: uzuexchange-ab863f5d-rotate-signer-before-migrating
format: 2
title: Uzu exchange admins must keep an order-signing key without real code
status: confirmed
severity: INFORMATIONAL
justification: Sales stop if no signing admin is left without real code; admins can add a new signing key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab863f5d6a6c30d96caec980da43f221e6bffc5a'
  name: UzuExchange
  code: verified
  code_url: https://etherscan.io/address/0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5#code
  proxy_of: '0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add an order-signing admin whose account stays without real code before any signing admin moves its account
  to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xab863f5d6a6c30d96caec980da43f221e6bffc5a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bc28ec473c3ab9c7aee12813fc0a642361f37dc5'
  says: the proxy runs the UzuExchange implementation
  for:
  - notes
- id: recover
  source: '0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5'
  file: contracts/exchange/UzuExchange.sol
  lines:
  - 228
  - 229
  has: .recover(adminSign);
  says: processOrder recovers the signer of the order hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: isadmin
  source: '0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5'
  file: contracts/exchange/UzuExchange.sol
  line: 230
  has: 'require(isAdmin(recoverdAddress), "UzuExchange: invalid order signer");'
  says: the recovered signer must be an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addadmin
  source: '0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5'
  file: contracts/access/AdminPool.sol
  line: 36
  has: function addAdmin(address _newAdmin) public virtual onlyAdmin {
  says: an admin can add an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: removeadmin
  source: '0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5'
  file: contracts/access/AdminPool.sol
  line: 60
  has: function removeAdmin(address _adminToRemove) public virtual onlyAdmin {
  says: an admin can remove an admin
  for:
  - evidence-1
  - what
- id: onlyadmin
  source: '0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5'
  file: contracts/access/AdminPool.sol
  line: 92
  has: require(_admin[_msgSender()], "Admin:onlyAdmin caller is not an Admin");
  says: admin functions check the caller, not a signature
  for:
  - action
  - justification
  - what
- id: added
  logs: '0xab863f5d6a6c30d96caec980da43f221e6bffc5a'
  topic: '0x44d6d25963f097ad14f29f06854a01f575648a1ef82f30e562ccd3889717e339'
  from: 19553717
  to: 19553717
  has: a1d131b29dfbdd09bd5f1a632e0c2f84e17d2a06
  says: the deploying account was added as admin at deployment
  for:
  - evidence-2
- id: deployer-admin
  call: '0xab863f5d6a6c30d96caec980da43f221e6bffc5a'
  fn: isAdmin(address)(bool)
  args:
  - '0xa1d131b29dfbdd09bd5f1a632e0c2f84e17d2a06'
  is: 'true'
  says: the deploying account is an admin at the block
  for:
  - evidence-2
  - justification
- id: deployer-eoa
  code: '0xa1d131b29dfbdd09bd5f1a632e0c2f84e17d2a06'
  is: empty
  says: the deploying admin has no code
  for:
  - evidence-2
- id: fund-proxy
  call: '0xab863f5d6a6c30d96caec980da43f221e6bffc5a'
  fn: fundTransferProxy()(address)
  is: '0x64FcEfe0F3016856D2742Ba5061d2F812DE6BF10'
  says: the exchange's fund transfer proxy
  for:
  - evidence-3
- id: fund-admin
  call: '0x64fcefe0f3016856d2742ba5061d2f812de6bf10'
  fn: isAdmin(address)(bool)
  args:
  - '0xab863f5d6a6c30d96caec980da43f221e6bffc5a'
  is: 'true'
  says: the fund transfer proxy accepts this exchange as an admin
  for:
  - evidence-3
- id: nft-admin
  call: '0x55e327552737dd4ac4e0a7bd91e010fe5c181145'
  fn: isAdmin(address)(bool)
  args:
  - '0xab863f5d6a6c30d96caec980da43f221e6bffc5a'
  is: 'true'
  says: the NFT transfer proxy accepts this exchange as an admin
  for:
  - notes
- id: buyer-pays
  source: '0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5'
  file: contracts/exchange/UzuExchange.sol
  lines:
  - 268
  - 272
  has: fundTransferProxy.depositERC20ToVault(
  says: the buyer's payment is moved into the vault
  for:
  - evidence-3
  - whose
- id: seller-paid
  source: '0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5'
  file: contracts/exchange/UzuExchange.sol
  lines:
  - 284
  - 287
  has: fundTransferProxy.transferNativeTokenFromVault(
  says: the seller is paid from the vault
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ab863f5d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: UzuExchange settles sales only on an admin''s
    ECDSA order signature, and admins add or remove admins by direct call. Author and refuter agree; verify_card
    accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processOrder requires an ECDSA-recovered admin (UzuExchange.sol 228-230); onlyAdmin addAdmin/removeAdmin (AdminPool.sol 36,60,92); deployer admin, no code; tx 0x53f2 deploys proxy"
  claims: "19e1757fbf507fe285759f621038eb49f84b19727c98b3c58488ade3ae27913b"
related: []
---

## What happens

This NFT exchange settles a sale only when an admin signs the order, and it checks that signature with ECDSA. An admin whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working. Admins add or remove admins by a direct call.

## Evidence

- [processOrder](https://etherscan.io/address/0xbc28ec473c3ab9c7aee12813fc0a642361f37dc5#code) recovers the order signature with ECDSA and requires an admin; addAdmin and removeAdmin change the admins.
- [The deploying account](https://etherscan.io/tx/0x53f2789aace0fbcfdb798b7bb4b59425f2b6e6ed1c504bcc961edf39eeea012d) became an admin at deployment, is still one, and has no code.
- The exchange is an admin of its [fund transfer proxy](https://etherscan.io/address/0x64fcefe0f3016856d2742ba5061d2f812de6bf10), which moves the buyers' and sellers' payments.

## Reviewer notes

### Mechanism

The proxy runs UzuExchange (EIP-1967 slot). processOrder (UzuExchange.sol 212-364) checks the order fields, recovers the EIP-712 order hash with OpenZeppelin ECDSA (lines 228-229) and requires isAdmin of the recovered address (line 230); then it moves the buyer's payment into the vault and pays the seller and royalties through the fund transfer proxy, and moves the NFT through the NFT transfer proxy. Admins are a mapping (AdminPool.sol); addAdmin, addAdminBatch and removeAdmin are onlyAdmin, which checks _msgSender() directly, not a signature (line 92). So an admin whose account moves to real code cannot sign orders, but can still call addAdmin from its new code if that code makes calls, and any other admin can add a new signing key. The deployer 0xa1d131b2... was added at deployment (AdminAdded at block 19,553,717), is still an admin at the block and has no code. The exchange proxy is an admin of both transfer proxies at the block, so it is wired in. Other admins may have been added later (only AdminAdded logs show them); they do not change the verdict.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for admins with code: processOrder calls ECDSAUpgradeable.recover only (UzuExchange.sol 228-230), which has no ERC-1271 branch.
- Ruled out: signer-upgrade-only (the row's old issue): the admin set is a mapping that addAdmin and removeAdmin change (AdminPool.sol 36-38, 60-62); no upgrade is needed to replace a signer.
- Ruled out: unused-implementation: this address is the proxy; its initializer has run (slot 0 is 1) and it is an admin of both transfer proxies at the block.
- Ruled out: a direct path to settle an order without a signature: processOrder is the only settling function and always recovers adminSign.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
