Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013327;
	b=n+wT+F+eQypn2hSaXpdIGPLQ1S/In9bXbjUi63IdgzDiuwmtt6rvdO0T9xZoAKinpNUx
	 bnQrL38G48ZOn+NjNIBoV68BunF7jT7mQwBwqXwsOjYPjsGzp+b5K96aKWIQ8xmu2nksO
	 N+WTOa0YGmvb92Q5FQ4CTt92H7+3gK+Seth1w/ihZElZebQX1Al978qkXa8DjUXJfPVI3
	 IL7YlJMlffGD9k0fTR24TMzBE4hO8Qhvt/oiOj15xGqa4lfQu2jBURtw499b7i7C6w6tv
	 5CciAeaSNyAZyAHygC8gaXJZG8yKKTGzjrom881+jghu7AkN0KmJaSxFUt7Jg+Oi8UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=ovbAOfpVFXZnRXwxFy0DqA1kU3gURuYJa+QlbNZQr58=;
	b=0rlETgbmSmW06ds1U+1uxHqkLjK8P5+AP9Y7TwMN3guYsS1y/tpMsbWxuBvJ6eokYs45
	 aRt0BhyreGI3g6DFXHvIW7NK9wlpmhGtXiU9CdrPlVTf1henRX3QInilfVr3p5XJ34eir
	 Mu8dMOpZt7lVg18OgN6q2Ijj4fNp6aBdMLNWlr/8TGDtNU6455Cfv8xkAzjAQB4ZKb6ll
	 V3UXGgoUEajpJz9/9zDeVmAVjunQFGThM9bV76rKyM5BEVX6x5Zjh0tgBvzxRo1r7ICYm
	 NUJAbywKN+CTu/itzLwEqe/+t2KLgWlXSOftT8b4i6C78mKA4OFoIHY3EKVfFCUa6Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxJxab1s;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C06606A31C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 04:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C06606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxJxab1s
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b563e32936so5526510c88.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 20:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013327; x=1796618127; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ovbAOfpVFXZnRXwxFy0DqA1kU3gURuYJa+QlbNZQr58=;
        b=AxJxab1swFbkzThgwn3Rb5vxi5KXRN5Z5CznG62lHMHJ/+/8utlTfD6VRw7Ky34DJe
         U4m/4s13N7+y8RV4u79MR8JvvV+FoF3nKvOBEDMitFJSFANBmjvrDh3vDqjLctmvWf0Y
         cJSUYGdRV4Q+y0uAETTRyV1vgQRRMUNqmjoEHGk60gwDYlwaQwOO7AAKRCPma6Z6wCSm
         EXT4c15XDtpWif9P+xCiTJ0jS4FqUYpONNED+6BwPT8rl8vAI0ocdf+VKEd7VUUzVJix
         +ld65HIzArl1OSEsocffcNknQ6+V0ZDDjgf4Mn5rm+usfloA9JFh3LO/qJQ20Cg5vyLz
         dCZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013327; x=1796618127;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ovbAOfpVFXZnRXwxFy0DqA1kU3gURuYJa+QlbNZQr58=;
        b=vCcQ6vusTR9qwn9jnB8Do2lLLkZ8r9aZRJayR9bvMjpUzmwGAEYDi1Y/RX9GJXbY8H
         eZRW1rl3JKyXIxN9HVM5R9t65IY9b5PALSzEFMlqS5NsjpmLMMgu+gkL6ArRPJ5bFdZQ
         bZHBb+FbYG0Aw9UmeqXNJcYADMOt950OSuZ0dSXYhpE6bJigha45bUoBvB40qqWYGkp/
         av3R5lFkzNpSnMLnrRcaCqMospJv03lsVnRyHrEEM41thc/pydeP0b33qHJyHHGVkiEO
         L/hqcqo/d7xEMa3urOdVQIzMWlPTsSCpqcGzj0GN9qL1iK5vega7FjbihSdQcJIu7Oys
         fUoQ==
X-Gm-Message-State: APuU4Z9ile/La/mHlo7Utq8/g0BrvFeVvj4yBOZzFEQoVIvHuOMTjQG5
	H9eAcRlWwyCCXU3z0SEG8e7C4IdTBLUtZZ7+WO21fJY8JjaFZgsZWVWy
X-Gm-Gg: AZFdTZdW3bUjWBIVeqzW338acxcGO+iGmqlubqBZcd3647XVN9CWt8921hPVH81wrFz
	pmJplmcxkFGKOWttKUQz/EHw+25JzSx4mxvd9dktEeFTDSa9aRm/eO15Kly3m+K7gTz+EjIegHh
	e47/NC2rUbh1QJEPFNIWrfNzOE8xgKKcx/SppFl5e9iRzM4xL1ddGaqezNUkfQKe6nsdFAYylLR
	pPHiSBKe1Rm43IFGL/Y67NmU+isnXW//CpfoOcx2zcRTAwyOvSN6AOsLyGxkJd1j6wD1jUN2Wth
	5gXAhCmHUYDKNh8W2SpHWjZjpnTE2oRIpE8yla48K5IqU2m2hRhZ+EcVhKZCEr85aonrMCqjCfA
	Y30kwx8aNwXLoXsl6QF0llgbSVvJbIFwd4es8uVTKSGj7UugYlL+0fGdHePi364bHP7EtudNeCw
	KDyYlW+AiDKk//gafwYAZ9J+IYEk+rz+09RQJ7SSeCTWYWpP+dXSZ+gcEZkKiZC4YOOaoRQ1/Qt
	3WRfPbeXAy6tF3GqMaTtU7D+1pAZlJaTq7496vNfiFIcACXRYp+JBrAt7DzZvpDlLYqiBUIaUql
	2Le++ZtE6rD2O1Kt+etovCWUiyPdiOZRDbnBcjmAoVfLbUig3MD99NrIh9+YA5y8iIDY
X-Received: by 2002:a05:701a:cc96:20b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b5826535c1mr17564786c88.17.1796013326517;
        Sun, 29 Nov 2026 20:35:26 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm86612454c88.6.2026.11.29.20.35.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:35:26 -0800 (PST)
Date: Sun, 29 Nov 2026 20:35:25 -0800
Message-ID: <aad705560d3d562f7ad7703092433a88@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	Michael Zaidman <michael.zaidman@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
In-Reply-To: <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com>
References: <20261117200423.19561-1-michael.zaidman@gmail.com> <20261117200423.19561-4-michael.zaidman@gmail.com> <sashiko-outbox-219595@kernel.org> <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Linus,

On Mon, Nov 30, 2026 at 12:17:47AM +0100, Linus Walleij wrote:
> And yet your LLM inference fails to see what kind of architectural
> violation this is. And this should be [Severity: Critical]

Thank God LLMs still cannot figure out architectural direction on their
own, otherwise we would all be out of a job...

...
> I wonder if I can add something to review-prompts to make it
> detect things like this better?

Yes, kernel/subsystem/gpio.md in review-prompts would be the place for
it. It already triggers on gpio_chip usage anywhere in the tree, whereas
a separate pinctrl guide would not load when a driver avoids pinctrl
altogether.

That said, this rule is not really documented in the kernel tree either,
so neither humans nor LLMs have much to go on. If the diff below matches
what you have in mind, I am happy to send it as a proper patch.

Thanks.

diff --git a/Documentation/driver-api/gpio/driver.rst b/Documentation/driver-api/gpio/driver.rst
index 3e53374c7e9f..7cd34b3d1672 100644
--- a/Documentation/driver-api/gpio/driver.rst
+++ b/Documentation/driver-api/gpio/driver.rst
@@ -284,6 +284,20 @@ supports more versatile control over electrical properties and can handle
 different pull-up or pull-down resistance values.
 
 
+Multiplexed GPIO pins
+---------------------
+
+If pins handled by a GPIO controller can be multiplexed between GPIO and
+other hardware functions (such as UART, I2C, SPI, clock, or LED signals),
+do not implement ad-hoc pin-function selection in the GPIO driver or expose
+custom sysfs attributes to change pin modes. Implement a combined pin
+control and GPIO driver under ``drivers/pinctrl/`` instead. When the pins
+are part of a multi-function or bridge device handled in another subsystem
+(such as USB or HID), spawn a child device (for example, a platform device)
+for the combined driver. See Documentation/driver-api/pin-control.rst for
+details.
+
+
 GPIO drivers providing IRQs
 ===========================
 
diff --git a/Documentation/driver-api/pin-control.rst b/Documentation/driver-api/pin-control.rst
index 80106e44a368..27d5e3b1fc49 100644
--- a/Documentation/driver-api/pin-control.rst
+++ b/Documentation/driver-api/pin-control.rst
@@ -1470,6 +1470,28 @@ will be done when the state is activated, so in effect one specific pin
 can be used by different functions at different times on a running system.
 
 
+Userspace pin multiplexing
+==========================
+
+Drivers must not expose custom per-driver userspace interfaces (such as
+driver-specific sysfs attributes) for inspecting or changing pin multiplexing
+and pin function selection. Pin multiplexing must be implemented through the
+pin control subsystem in ``drivers/pinctrl/``.
+
+When a multi-function or bridge device lives in another subsystem (for example,
+a USB or HID adapter combining I2C, serial, and multiplexed GPIO pins), spawn a
+child device such as a platform device and implement a combined pin control and
+GPIO driver under ``drivers/pinctrl/`` rather than adding ad-hoc mux controls
+to the parent driver.
+
+If hotpluggable or otherwise non-firmware-described hardware genuinely needs
+userspace control over pin groups and functions (because Device Tree, ACPI, or
+board mappings cannot describe the wiring), that support must be designed as a
+standardized interface in the pin control core rather than per-driver sysfs
+files. The ``pinmux-select`` debugfs file described below is for debugging only
+and is not a stable userspace ABI.
+
+
 Debugfs files
 =============
 

-- 
Dmitry
