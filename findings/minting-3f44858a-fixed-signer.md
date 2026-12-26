---
id: minting-3f44858a-fixed-signer
format: 2
title: Seed Capital mint stops if its fixed data signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the key takes real code, minters lose this mint and cannot make it vouch; the team would have
  to deploy a new one.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  name: Minting
  code: verified
  code_url: https://etherscan.io/address/0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb47494b3d487b82b78af230c8460a12272389755'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before that key's account takes real code, deploy a minting contract with another key and set it with setverificationcontract.
evidence_level: source
checks:
- id: ecr
  source: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  file: contracts/VerifySignature.sol
  line: 60
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the packet's signature is recovered with ecrecover
  for:
  - evidence-1
- id: rec
  source: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  file: contracts/VerifySignature.sol
  line: 51
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: verify passes only when the recovered address equals the signer argument, with no other route
  for:
  - evidence-1
  - what
- id: eq
  source: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  file: contracts/minting.sol
  line: 115
  has: require(signer == dataprovider, "Signer is not dataprovider");
  says: the signer must be the stored data provider
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  file: contracts/minting.sol
  line: 45
  has: dataprovider = _dataprovider;
  says: the data provider is set in the constructor, the only place it is written
  for:
  - evidence-1
  - justification
  - what
- id: who-sends
  source: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  file: contracts/minting.sol
  lines:
  - 94
  - 102
  has: ) external payable {
  says: 'mintwithSignedData is payable and has no caller check: the minter sends it with the packet'
  for:
  - justification
  - what
  - whose
- id: price
  source: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  file: contracts/minting.sol
  line: 119
  has: require(msg.value >= mint_price, "Insufficient payment");
  says: the minter pays the mint price, 0.15 ETH (line 20)
  for:
  - what
  - whose
- id: minter
  storage: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  slot: '0x1'
  is: '0x000000000000000000000000db7805468c975d7157c02b44d43e3ad2d549f664'
  says: the contract mints through 0xdb78...f664
  for:
  - what
- id: nft
  call: '0xdb7805468c975d7157c02b44d43e3ad2d549f664'
  fn: name()(string)
  is: Seed Capital
  says: the NFT it mints is named Seed Capital
  for:
  - what
- id: nftback
  call: '0xdb7805468c975d7157c02b44d43e3ad2d549f664'
  data: '0xe4939f9d'
  is: '0x0000000000000000000000003f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  says: the NFT names this address as its minting contract
  for:
  - notes
- id: dp
  storage: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  slot: '0x2'
  is: '0x0000000000000000000000009777f6c5044d4ebf0a7fea82be090c6a4a594e38'
  says: the data provider is 0x9777f6c5044d4ebf0a7fea82be090c6a4a594e38
  for:
  - action
- id: dpcode
  code: '0x9777f6c5044d4ebf0a7fea82be090c6a4a594e38'
  is: empty
  says: the data provider has no code today
  for:
  - action
  - what
- id: dpnonce
  nonce: '0x9777f6c5044d4ebf0a7fea82be090c6a4a594e38'
  is: 0
  says: the data provider has sent no transaction; it is presumed live
  for:
  - notes
- id: nonce
  call: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  fn: nonce()(uint256)
  is: '414'
  says: the last minted token number is 414
  for:
  - what
- id: max
  call: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  fn: maxnonce()(uint256)
  is: '1601'
  says: token numbers must stay below 1,601
  for:
  - what
- id: cur
  call: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  fn: currentcurator()(address)
  is: '0xbC49de68bCBD164574847A7ced47e7475179C76B'
  says: a curator is set, so the mint is not blocked by its curator check
  for:
  - what
- id: artist
  call: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  fn: artistmintcounter()(uint256)
  is: '1'
  says: the owner's own mint has one left
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: nft-admin
  call: '0xdb7805468c975d7157c02b44d43e3ad2d549f664'
  fn: admin()(address)
  is: '0xb47494b3d487b82b78af230c8460a12272389755'
  says: the NFT's admin is 0xb47494b3
  for:
  - action
- id: nft-admin-key
  nonce: '0xb47494b3d487b82b78af230c8460a12272389755'
  min: 495
  says: the admin's account has sent 495 transactions
  for:
  - notes
- id: nft-repoint
  call: '0xdb7805468c975d7157c02b44d43e3ad2d549f664'
  fn: setverificationcontract(address)()
  args:
  - '0xca11bde05977b3631167028862be2a173976ca11'
  from: '0xb47494b3d487b82b78af230c8460a12272389755'
  is: []
  says: the admin can name another minting contract for the NFT in one call
  for:
  - action
  - justification
  - what
- id: nft-repoint-other
  call: '0xdb7805468c975d7157c02b44d43e3ad2d549f664'
  fn: setverificationcontract(address)()
  args:
  - '0xca11bde05977b3631167028862be2a173976ca11'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: only admin can set verificationcontract
  says: another account cannot
  for:
  - notes
- id: nonce414
  call: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  fn: nonce()(uint256)
  is: '414'
  says: the last minted token is 414
  for:
  - what
- id: uri414
  call: '0xdb7805468c975d7157c02b44d43e3ad2d549f664'
  fn: tokenURI(uint256)(string)
  args:
  - 414
  is: 'data:text/plain,{"name":"Certificate of Growth 414", "description":"Seed Capital - Certificates of Growth",
    "image": "data:image/svg+xml;base64,PD94bWwgdmVyc2lvbj0nMS4wJyBlbmNvZGluZz0nVVRGLTgnPz48c3ZnIHhtbG5zPSdodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZycgeG1sbnM6eGxpbms9J2h0dHA6Ly93d3cudzMub3JnLzE5OTkveGxpbmsnIHg9JzBweCcgeT0nMHB4JyB3aWR0aD0nNDgwcHgnIGhlaWdodD0nNzQwcHgnIHZpZXdCb3g9JzAgMCA0ODAgNzQwJyBlbmFibGUtYmFja2dyb3VuZD0nbmV3IDAgMCA0ODAgNzQwJyB4bWw6c3BhY2U9J3ByZXNlcnZlJz48cmVjdCB5PScxNDAnIGZpbGw9JyMxNDE0MTQnIHdpZHRoPSc0ODAnIGhlaWdodD0nNTAwJy8+PGxpbmVhckdyYWRpZW50IGlkPSdTVkdJRF80XycgZ3JhZGllbnRVbml0cz0ndXNlclNwYWNlT25Vc2UnIHgxPSc0MDUnIHkxPSc1ODAnIHgyPSc0MDUnIHkyPScyMjAuMTE5MSc+IDxzdG9wICBvZmZzZXQ9JzAnIHN0eWxlPSdzdG9wLWNvbG9yOiMwMEZGMDAnLz4gPHN0b3AgIG9mZnNldD0nMScgc3R5bGU9J3N0b3AtY29sb3I6I0MyMDAwQicvPiA8L2xpbmVhckdyYWRpZW50PiA8cmVjdCB4PSczOTAnIHk9JzIyMC4xMTknIGZpbGw9J3VybCgjU1ZHSURfNF8pJyB3aWR0aD0nMzAnIGhlaWdodD0nMzU5Ljg4MScvPjxsaW5lYXJHcmFkaWVudCBpZD0nU1ZHSURfNV8nIGdyYWRpZW50VW5pdHM9J3VzZXJTcGFjZU9uVXNlJyB4MT0nMzc1JyB5MT0nNTgwJyB4Mj0nMzc1JyB5Mj0nMjIwLjExOTEnPiA8c3RvcCAgb2Zmc2V0PScwJyBzdHlsZT0nc3RvcC1jb2xvcjojMTQxNDE0Jy8+IDxzdG9wICBvZmZzZXQ9JzEnIHN0eWxlPSdzdG9wLWNvbG9yOiMwMEEwQzYnLz4gPC9saW5lYXJHcmFkaWVudD48cGF0aCBvcGFjaXR5PScwLjI1JyBmaWxsPSdub25lJyBzdHJva2U9JyNFQkVCRUInIHN0cm9rZS13aWR0aD0nMicgc3Ryb2tlLW1pdGVybGltaXQ9JzEwJyBkPSdNMzAwLDIyMHYzNjAgTTI0MCwyMjB2MzYwIE0xODAsMjIwIHYzNjAgTTEyMCwyMjB2MzYwIE02MCwyMjB2MzYwIE0zNjAsNTIwSDAgTTM2MCw0NjBIMCBNMzYwLDQwMEgwIE0zNjAsMzQwSDAgTTM2MCwyODBIMCcvPjxyZWN0IHg9JzM2MCcgeT0nMjYwJyBvcGFjaXR5PScwLjI1JyBmaWxsPScjRUJFQkVCJyB3aWR0aD0nMzAnIGhlaWdodD0nMTIwJy8+PHJlY3QgeD0nMzkwJyB5PScyNDAnIG9wYWNpdHk9JzAuMjUnIGZpbGw9JyNFQkVCRUInIHdpZHRoPSczMCcgaGVpZ2h0PScxNjAnLz48cmVjdCB4PSczNjAnIHk9JzIyMC4xMTknIGZpbGw9J3VybCgjU1ZHSURfNV8pJyB3aWR0aD0nMzAnIGhlaWdodD0nMzU5Ljg4MScvPjxsaW5lYXJHcmFkaWVudCBpZD0nU1ZHSURfMV8nIGdyYWRpZW50VW5pdHM9J3VzZXJTcGFjZU9uVXNlJyB4MT0nMTgwLjAwMDUnIHkxPSc4NTMnIHgyPScxODAuMDAwNScgeTI9JzE2MC4wMDA1Jz4gPHN0b3AgIG9mZnNldD0nMCcgc3R5bGU9J3N0b3AtY29sb3I6IzEzYjliYztzdG9wLW9wYWNpdHk6MCcvPjxzdG9wICBvZmZzZXQ9JzAuNScgc3R5bGU9J3N0b3AtY29sb3I6IzEzYjliYycvPiA8c3RvcCAgb2Zmc2V0PScxJyBzdHlsZT0nc3RvcC1jb2xvcjojMTNiOWJjO3N0b3Atb3BhY2l0eTowJy8+PC9saW5lYXJHcmFkaWVudD4gPHJlY3QgeT0nMTYwJyBmaWxsPSd1cmwoI1NWR0lEXzFfKScgd2lkdGg9JzM2MCcgaGVpZ2h0PSc0ODAnLz48bGluZWFyR3JhZGllbnQgaWQ9J1NWR0lEXzJfJyBncmFkaWVudFVuaXRzPSd1c2VyU3BhY2VPblVzZScgeDE9JzAnIHkxPSc0MDAnIHgyPScyNzcnIHkyPSc0MDAnPjxzdG9wICBvZmZzZXQ9JzAnIHN0eWxlPSdzdG9wLWNvbG9yOiNmNjNmM2M7c3RvcC1vcGFjaXR5OjAnLz48c3RvcCAgb2Zmc2V0PScwLjUnIHN0eWxlPSdzdG9wLWNvbG9yOiNmNjNmM2MnLz4gPHN0b3AgIG9mZnNldD0nMScgc3R5bGU9J3N0b3AtY29sb3I6I2Y2M2YzYztzdG9wLW9wYWNpdHk6MCcvPjwvbGluZWFyR3JhZGllbnQ+IDxyZWN0IHk9JzE2MCcgZmlsbD0ndXJsKCNTVkdJRF8yXyknIHdpZHRoPSczNjAnIGhlaWdodD0nNDgwJy8+PGxpbmVhckdyYWRpZW50IGlkPSdTVkdJRF8zXycgZ3JhZGllbnRVbml0cz0ndXNlclNwYWNlT25Vc2UnIHgxPScyMjAuMDIyNScgeTE9JzMyOS40NDUzJyB4Mj0nMjQwJyB5Mj0nMjE5LjQ0NScgZ3JhZGllbnRUcmFuc2Zvcm09J21hdHJpeCgzLjYgMCAwIDMuNiAtNjg0LjA3NjIgLTYwNiknPiA8c3RvcCAgb2Zmc2V0PScwJyBzdHlsZT0nc3RvcC1jb2xvcjpoc2woMTI2LDEwMCUsODklKTtzdG9wLW9wYWNpdHk6MCcvPiA8c3RvcCAgb2Zmc2V0PScxJyBzdHlsZT0nc3RvcC1jb2xvcjpoc2woMTI2LDEwMCUsODklKScvPiA8L2xpbmVhckdyYWRpZW50PiA8cmVjdCB5PScyMjAnIGZpbGw9J3VybCgjU1ZHSURfM18pJyB3aWR0aD0nMzYwLjAwMScgaGVpZ2h0PSczNjAnLz48cGF0aCBmaWxsPScjRUJFQkVCJyBkPSdNMCw1ODB2MTYwaDQ4MFY1ODBIMHonLz4gPHBhdGggZmlsbD0nI0VCRUJFQicgZD0nTTAsMHYyMjBoNDgwVjBIMHonLz48cGF0aCBvcGFjaXR5PScwLjI1JyBmaWxsPSdub25lJyBzdHJva2U9JyNFQkVCRUInIHN0cm9rZS13aWR0aD0nMicgc3Ryb2tlLW1pdGVybGltaXQ9JzEwJyBkPSdNMzAwLDIyMHYzNjAgTTI0MCwyMjB2MzYwIE0xODAsMjIwdjM2MCBNMTIwLDIyMHYzNjAgTTYwLDIyMHYzNjAgTTM2MCw1MjBIMCBNMzYwLDQ2MEgwIE0zNjAsNDAwSDAgTTM2MCwzNDBIMCBNMzYwLDI4MEgwJy8+PHRleHQgdHJhbnNmb3JtPSdtYXRyaXgoMSAwIDAgMSAxMCAxODUuMjA2MSknIGZvbnQtZmFtaWx5PSdBcmlhbCcgZm9udC1zaXplPScxNic+U29pbCBNb2lzdHVyZSAoeC1heGlzKTwvdGV4dD48dGV4dCB0cmFuc2Zvcm09J21hdHJpeCgxIDAgMCAxIDEwIDE0MS40NTYxKScgZm9udC1mYW1pbHk9J0FyaWFsJyBmb250LXNpemU9JzE2Jz5UaW1lPC90ZXh0Pjx0ZXh0IHRyYW5zZm9ybT0nbWF0cml4KDEgMCAwIDEgMTAgNjA1LjIwNjEpJyBmb250LWZhbWlseT0nQXJpYWwnIGZvbnQtc2l6ZT0nMTYnPlBsYW50PC90ZXh0Pjx0ZXh0IHRyYW5zZm9ybT0nbWF0cml4KDEgMCAwIDEgMTAgNjUxLjQ1NjEpJyBmb250LWZhbWlseT0nQXJpYWwnIGZvbnQtc2l6ZT0nMTYnPkxvY2F0aW9uPC90ZXh0Pjx0ZXh0IHRyYW5zZm9ybT0nbWF0cml4KDEgMCAwIDEgMjUwIDE4NS4yMDYxKScgZm9udC1mYW1pbHk9J0FyaWFsJyBmb250LXNpemU9JzE2Jz5UZW1wZXJhdHVyZSAoeS1heGlzKTwvdGV4dD48dGV4dCB0cmFuc2Zvcm09J21hdHJpeCgxIDAgMCAxIDQyNy4wMDI5IDI0MS40NTU2KScgZmlsbD0nI0VCRUJFQicgZm9udC1mYW1pbHk9J0FyaWFsJyBmb250LXNpemU9JzE2Jz50ZXJyYTA8L3RleHQ+PHRleHQgdHJhbnNmb3JtPSdtYXRyaXgoMSAwIDAgMSA5IDgwLjczNDkpJyBmaWxsPScjMTQxNDE0JyBmb250LWZhbWlseT0nVGltZXMtUm9tYW4sIFRpbWVzJyBmb250LXNpemU9JzQ1Jz5DZXJ0aWZpY2F0ZSBvZiBHcm93dGggPC90ZXh0Pjx0ZXh0IHRyYW5zZm9ybT0nbWF0cml4KDEgMCAwIDEgMjQ5IDIwNS4zMzY0KScgZmlsbD0nIzE0MTQxNCcgZm9udC1mYW1pbHk9J0NvdXJpZXIsIG1vbm9zcGFjZScgZm9udC1zaXplPScyNCc+MjIsMTlDPC90ZXh0Pjx0ZXh0IHRyYW5zZm9ybT0nbWF0cml4KDEgMCAwIDEgOSAyMDUuMzM1OSknIGZpbGw9JyMxNDE0MTQnIGZvbnQtZmFtaWx5PSdDb3VyaWVyLCBtb25vc3BhY2UnIGZvbnQtc2l6ZT0nMjQnPjczLDUwJTwvdGV4dD48dGV4dCB0cmFuc2Zvcm09J21hdHJpeCgxIDAgMCAxIDEwIDY3MS41ODU5KSc+PHRzcGFuIHg9JzAnIHk9JzAnIGZpbGw9JyMxNDE0MTQnIGZvbnQtZmFtaWx5PSdDb3VyaWVyLCBtb25vc3BhY2UnIGZvbnQtc2l6ZT0nMjQnPkFydCBEdWJhaTwvdHNwYW4+PHRzcGFuIHg9JzAnIHk9JzIwJyBmaWxsPScjMTQxNDE0JyBmb250LWZhbWlseT0nQ291cmllcicgZm9udC1zaXplPScyNCc+RmluZ2VycHJpbnRzIERBTzwvdHNwYW4+PC90ZXh0Pjx0ZXh0IHRyYW5zZm9ybT0nbWF0cml4KDEgMCAwIDEgMTAgNjI1LjMzNTkpJyBmaWxsPScjMTQxNDE0JyBmb250LWZhbWlseT0nQ291cmllciwgbW9ub3NwYWNlJyBmb250LXNpemU9JzI0Jz5EeXBzaXMgbHV0ZXNjZW5zPC90ZXh0Pjx0ZXh0IHRyYW5zZm9ybT0nbWF0cml4KDEgMCAwIDEgNDEyLjM5MDYgODApJyBmaWxsPScjMTQxNDE0JyBmb250LWZhbWlseT0nQ291cmllciwgbW9ub3NwYWNlJyBmb250LXNpemU9JzI0Jz40MTQ8L3RleHQ+PHRleHQgdHJhbnNmb3JtPSdtYXRyaXgoMSAwIDAgMSAxMCAxNjEuNTg1OSknIGZpbGw9JyMxNDE0MTQnIGZvbnQtZmFtaWx5PSdDb3VyaWVyLCBtb25vc3BhY2UnIGZvbnQtc2l6ZT0nMjQnPlN1biwgMTMgTWFyIDIwMjIgMTM6MTU6MDcgR01UPC90ZXh0Pjx0ZXh0IHRyYW5zZm9ybT0nbWF0cml4KDEgMCAwIDEgMTE3IDMxNiknIGZpbGw9JyNFQkVCRUInIGZvbnQtZmFtaWx5PSdDb3VyaWVyLCBtb25vc3BhY2UnIGZvbnQtc2l6ZT0nNDAnPis8L3RleHQ+PHRleHQgdHJhbnNmb3JtPSdtYXRyaXgoMSAwIDAgMSAzNjAgMzUxKScgZmlsbD0nI0VCRUJFQicgZm9udC1mYW1pbHk9J0NvdXJpZXIsIG1vbm9zcGFjZScgZm9udC1zaXplPSc0OSc+XzwvdGV4dD48dGV4dCB0cmFuc2Zvcm09J21hdHJpeCgxIDAgMCAxIDM5MCAyOTApJyBmaWxsPScjRUJFQkVCJyBmb250LWZhbWlseT0nQ291cmllciwgbW9ub3NwYWNlJyBmb250LXNpemU9JzQ5Jz5fPC90ZXh0Pjwvc3ZnID4=","attributes":
    [{"trait_type":"Venue","value":"Art Dubai"},{"trait_type":"Curator","value":"Fingerprints DAO"}]}'
  says: token 414's data packet is dated Sun, 13 Mar 2022 13:15:07 GMT (Art Dubai, Fingerprints DAO)
  for:
  - what
- id: mint414
  logs: '0xdb7805468c975d7157c02b44d43e3ad2d549f664'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000b47494b3d487b82b78af230c8460a12272389755'
  - '0x000000000000000000000000000000000000000000000000000000000000019e'
  from: 14378608
  to: 14378608
  count: 1
  says: token 414, the last, was minted in block 14,378,608 (13 March 2022)
  for:
  - what
- id: tx414
  tx: '0x38eb0e94cfe34f28db58561cc69ef50fc05056a861ff2b26a7ade948ab46a7d2'
  to: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  ok: true
  says: the last mint was a mintwithSignedData call to this contract
  for:
  - what
- id: curator-done
  call: '0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29'
  fn: curators(address)(uint256,uint256,bool,uint256)
  args:
  - '0xbC49de68bCBD164574847A7ced47e7475179C76B'
  is:
  - '5'
  - '0'
  - true
  - '0'
  says: the current curator is whitelisted to withdraw (the exhibition is over) and has withdrawn its shares
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f44858a, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''The mint is open'' omits that it is dormant: the last token, 414, was minted on 13
    March 2022 (block 14,378,608) and the curator was released to withdraw; the card should say the mint has been
    idle since March 2022 and that its live owner could restart it (the card was edited after this answer)'
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A mint that needs a data packet signed by dataprovider, set only in the constructor. Minters send
    it and cannot make the key vouch: third-party, INFORMATIONAL, since only the refused mint is at stake. I answered
    the author''s question: the NFT''s admin, a live account, can name a new minting contract (run from the admin
    and from a stranger), so the action is that. The refuter objected that the mint has been idle since March 2022;
    the card now says so.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: line 115 requires the recovered signer to be dataprovider, written only in the constructor; mint is open at token 414; a simulated setverificationcontract names a new minter"
  claims: "46b184fce4c0734168cda39dd9b7e0967e5be30b8df7dbde7eeaffeafddb48b4"
related: []
---

## What happens

Minters pay 0.15 ETH for a Seed Capital NFT with data signed by a data provider key set at deployment. If that key's account takes real code, mints here stop, and minters cannot make it vouch. The NFT's admin can name a new minting contract. Open, but idle since March 2022 at token 414 of 1,600.

## Evidence

- [mintwithSignedData](https://etherscan.io/address/0x3f44858a52d64f6a9a998d4b6c89c1071c84fe29#code) recovers the packet's signer with ecrecover and requires the data provider set in the constructor.

## Reviewer notes

### Mechanism

mintwithSignedData (minting.sol, lines 94-145) is payable and open to any caller. It calls verify (VerifySignature.sol, lines 33-52), which hashes the packet, recovers it with ecrecover (line 60) and compares the result with the signer argument; line 115 then requires that signer to equal dataprovider. dataprovider (line 18, storage slot 2) is written only in the constructor (line 45); no function sets it, and the contract is not a proxy. On success it mints through the Seed Capital NFT (slot 1), takes 0.15 ETH and pays the terra0 multisig. Packets must be under timelimit (2,200 s) old, so the key must keep signing fresh ones. At the block the data provider 0x9777f6c5... has no code and has sent no transaction (presumed live); nonce is 414, maxnonce 1601 (so up to 1,600), and a curator is set. The NFT's getter 0xe4939f9d returns this address. Amended text: the minter sends the key's signature and loses the mint when it is refused; the minter cannot make the key vouch, and no direct call replaces it: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a data provider with code: verify and recoverSigner have none (VerifySignature.sol, lines 33-61).
- Ruled out: a setter for dataprovider: it is set only in the constructor (minting.sol, line 45); owner functions change only the curator, time limit and value ranges.
- Ruled out: artistmint as a second path for minters: it is onlyOwner (line 70) and has 1 mint left (artistmintcounter() = 1).
- Ruled out: funds locked here: the contract holds 0 ETH at the block, and the current curator's shares are 0 and it is already cleared to withdraw.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the available gas, so nothing fails with nobody migrating.
- Ruled out: a delegated key: an account with an EIP-7702 delegation still recovers.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
