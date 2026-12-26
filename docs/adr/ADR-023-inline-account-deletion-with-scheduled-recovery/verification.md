# TLC verification for DeletionLease

**Passed** · TLC exit code 0 on 2026-12-25.

```
java -cp tla2tools.jar tlc2.TLC -workers 1 -config DeletionLease.cfg DeletionLease.tla
```

SHA-256 inputs:

- `DeletionLease.tla`: `20f6e6790c4150dac6deb8714752b944865548c610affaf13133747812301857`
- `DeletionLease.cfg`: `5bc2a2afe55b7cc9effe32fc937726d4714e8d495ba6be0a788fc6e2d938a87f`
- TLC jar: `b6cd3c359d6b9f5ee8af6699fb8e0e87606cbbff644954fbe79fd8f4b68da6f7`

TLC 2026.12.16 reported:

```
Model checking completed. No error has been found.
31 states generated, 18 distinct states found, 0 states left on queue.
```

The model starts after acceptance, permits a response while the job is due,
and checks exclusive ownership, verified completion replies, and eventual
completion under fair recovery. It does not model client deadlines, lost
responses, mobile recovery, or workers continuing beyond lease expiry.
