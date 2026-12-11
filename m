Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990323;
	b=gHaeDrnnRVgI0B7m+1u6SXl3Z7/CwW5tGxrVsYZlZmovaisrgUrsW/s5ip1r+plCw9RA
	 U4h30jiNW6ZympLGUPHlTRQ+dEF8AQykROJrBWsZX9LERjXq99Rgy5JorFgu+Sd3BQ+uY
	 Hptj09k8fAWsEyWATI7OH0Wv4U01Z5w4LUfciOcvqNkuN+bOZv6jBjC9jJPkSfr+kJt6y
	 r7jGivauFc3jnhqyXcwWyD3QNdJjD+fPIa/wBTAGAvyLyxRHkSQ6CK6EmRXjqRCXjpsas
	 mRoMwjpTcM2vD5ducGdZrPiaQ9pFETwLeUVt4FpBBqeHaqvwf0B9DV/0G1areukMxYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990323;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=phNN/sHbR3D789VpHzUdVKV8wzNybz1aQhIxUb+adV4=;
	b=myBd+ALNdRy6zk/6Alg0Eyvw2A5t7jUBAlhrmQ/n4EWLYVlN7ITNpHqEHDzXBCLnpkA0
	 tU3FtQ2ShosIL3Jf6d94uAFUnmB7t9nOcCQh6WpW8M4jf5mjFm84UTFI7ShB+98O7wjGf
	 mI1hPDNw5Iwm8cCxrJe0YsHNupNnehjSLmTWONbtkYSwJlx8wiGiSMHFSnnfTjC4aaQPt
	 CNil4x6w/t4zc6fsR7tE6V/8pKZufKcQ6vrZl5l7DZ/S12Ed+349V0cUjiWoM9XY5OQuf
	 dgZvPs+QbU8MjoCal2K17anpL+qVcz4Yp0vwOIQ/jnHumRNnmAThGMteiyfu9WQYaFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyFlgYoI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FFD606A329
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 11:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyFlgYoI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D0071F00A04
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 11:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990322;
	bh=phNN/sHbR3D789VpHzUdVKV8wzNybz1aQhIxUb+adV4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=XyFlgYoIzF0eyj+I2OfW0tSeQuDSN2cMPHW/I2fMlTRfQEVQG20z8Dfs3XwhYMx4E
	 NbCrm636ajR4+eRxUWOaWmzbtHmECttZiNChNXiwI8l5OGaBDT/S5M2M8qCt4Uq5vG
	 +1SYvSIYIzUIq8dwq9EnGIU1E2aZkXwzD1GazLkj3bT14IZbVxrFcunvLtw2iaiI2l
	 eIY6ISA9MBFs2FaVtjVfxEGxGMoeEmFuylFxlXnVjeK9E6FNdYwxPjLqiMm6DCg9Ny
	 Bh9lRmGZIAwmhvUhN3oCX7KjH/GzcA1jRMsEbGMqO2fNh0QUWEN0vSZWNJfZ40VHJo
	 Wz62HdZPP87EA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 9CE62198003A;
	Fri, 11 Dec 2026 06:58:40 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 06:58:40 -0500
X-ME-Sender: <xms:buUbazNoXzvYV7okugK-r0-2riYbrOXlWaqgvmd64zDuAQdhIIiqgQ>
    <xme:buUba4wD0CNBg9JSVh3fu3F1-dsl0eH-keiNFvQGURnNtBlRyWHeHnZ-aJPJDVqlj
    UEjU6oF-WbEM_yrraNY8hWr_6Y44fEguyffzdk01etdJbfKYWwkpCCCIQ>
X-ME-Proxy-Cause: dmFkZTGHy4+uYmC7XKLifGaSSVuFo0PBGjui5gfO1y9z/MRgUNVGOCok+QLlNbU+Wvcea7
    r6JHBMarCibCg791ki1RQhgcnBbZnKB8f773gRJN2xqnj+HxBMcZg3F981oU6twLRu7d4n
    4qZepvfh+m2f3OuCB5eBaOUmiRI/nn6WcVeRq5Rud8Pk2QEz0Lwh2C6+b3xyMRxsfyK+jz
    wmy4D0sLeCpYGOF0wi7iSZo5nUTu3adOd9iP/67wi+IwCzUizaM/Z4aObrpOnnWDc2icjk
    MbAoNgGYHbHsxsvkdvuxESCZx+sgcUHwtfOHtPpc1PaLwUaHXrK8RPWu+QUyZaLeC/22rz
    Smu8pLl1Io1yR4EbLCpbBGHEV80+mB9pLBYWWQUmQNRH7+qflOh4UBgPOfFQJwj8ssfj61
    9SEjyTtkfZWAFvbFMiI//Um2Rcnkzxl/a0tPAYsmRC9ORojb4dEoZvE6yRJoShuXRVl+LQ
    Yxs5DzXyGVJeNbFrW1SmNH2yDMYRD7mHgNoq7NwegHTDAZnr8eVw/7ejlK2VsGQDL2B7dp
    0yCUFWSIcNgpXCgAYj6gXwWYUjMg6S4bbj1C6/e3KITafQtWOqb4CPXfAPf80vH9QhFc8G
    VKCGcRvZb0wwcqZ10928wZUXntlOLjj10+Uk0u5I9/1udRtUuHwMwIlPra5A
X-ME-Proxy: <xmx:cOUba8j2HKFmoJcQZjU-MmYE5lKYWZd9vWewU99tA46QwhMwV80CBw>
    <xmx:cOUba_DgVQRNS8kLrp4fASBvOI-EU-ELnkDfmtWMg1u227dFB1sXIw>
    <xmx:cOUba6v0Jqa4axx92Rgq4a69vUi6lHD6pCtrHaG65GYY4pmr45d8QA>
    <xmx:cOUba7fMw3YOucF2f6ocVWh4wJsf-a078sZeXWNXbZRF6f0TgvGgAw>
    <xmx:cOUba3_kwWgKo_fJ4Zza2yS_yRZfpacnKrea8SqCOide1c306npmStyI>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id BFE4832A009C; Fri, 11 Dec 2026 06:58:38 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AUIkUAVUUfjN
Date: Fri, 11 Dec 2026 12:58:18 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org
Message-Id: <1eb650ca-8981-4dff-88b2-7f44798c5064@app.fastmail.com>
In-Reply-To: <sashiko-outbox-261386@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-5-arnd@kernel.org> <sashiko-outbox-261386@kernel.org>
Subject: Re: [PATCH v4 4/4] kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 16:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
>
> [Severity: Medium]
>
> arm64_elf_hwcaps[] in arch/arm64/kernel/cpufeature.c exposes
> HWCAP3_LS64_ACCDATA unconditionally when the CPU has FEAT_LS64_ACCDATA.  On
> the st64bv0 trap, do_el0_other() checks system_supports_ls64_accdata() and
> injects SIGILL instead of SIGBUS when CONFIG_ARM64_LS64_ACCDATA=n.
>
> Because CONFIG_ARM64_LS64_ACCDATA depends on CONFIG_IOMMU_SVA, it is off in
> both arm64 defconfig and tools/testing/selftests/arm64/config, so this test
> will fail by default on any FEAT_LS64_ACCDATA-capable CPU or emulator.
>
> Either gate HWCAP3_LS64_ACCDATA on CONFIG_ARM64_LS64_ACCDATA (and enable it
> in tools/testing/selftests/arm64/config), or check
> cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) in do_el0_other() when deciding
> between SIGBUS and SIGILL.

I fixed the hwcap now as I thought I had already.

     Arnd
