import Testing

@Test
func `a sweep takes over this failure without running it again`() {
    #expect(Bool(false), "Fails on purpose, for a few hours: rule-codes/Issues#119")
}
