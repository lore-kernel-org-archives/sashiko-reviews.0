Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818336;
	b=zYZM2r3BEQkpjEZBWrhO21te7XMARzIq3T8sIM5+8dP4FSmU5DTYvfpK9HrZ9sZkgEbJ
	 WjC4Xd1BEe2L1gesTTaejuUGP7XyR27iui7J/LukOxMDUqdNmg2JYDKZS5Y6t/qfQiZrT
	 ClB3NqXZfPKXyI5QAcDUwfydN7iLcAqStjCfgdjZ1nh0BpZFI/v137BjXYGzAWxtrH7J5
	 BoSAW9G8y7bH8DrkP2NLPcMujPqkWy+AtmggdO1lFTB2mAf9WGv7V71tfxGopRA2YP4wp
	 Xm1bY72QLXSXsRd/iuRQ7M8BSBLCZ0JrbbEB44JKTjXL30sGZBdpEkkD8kuEDc5xkxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GYhlNqMSCpbueLEBNyYQ7r1ZTSB+131vsl1s3RH21uU=;
	b=OyaNdQ0/0QnlxybhKIRwuI/nxBlDyCBnDTpqfycSYz2VVmvbF8NPI2lBqdVyVzCsOTIt
	 zJezbeowHSZkk9AG6wNrmAEs8v0q+ZerCQEaVsdrDP0W4tz+toEHtg9g6hmOyYXTXH8mZ
	 DX8yibMfd+Is+jo6UEnU+I/uDxNBs09op084NdlysMq/9VSVD/guQI9g+hfEFhFkJAr0m
	 5yudo7V8ZuwvhVYVQMI4Km0TqqehtVWQZSOeuY0VEr8i8V3RrIOOjSrhJWvJiwHwiQ53m
	 BaYEZGmkNC0APZRYRjTEy4QbRQdPqBs+X0nHqxtKJjJPK0QKhh0CJL9Cf62DNVCxUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBJ6uejh;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E10F606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 15:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E10F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBJ6uejh
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso19608692eec.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 01 Jan 2027 07:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798818335; x=1799423135; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYhlNqMSCpbueLEBNyYQ7r1ZTSB+131vsl1s3RH21uU=;
        b=zBJ6uejhrNZAMG65j6q1k18bfLu7FvfF5SlZgpWLyXOZZmf8ee7PwL8oW/VeUJr6fB
         Q1o7FxCeP3eeYMKbhVc/OUojHqCrqCti82DRjzujJschdvSLak2+ne74Jgaw7lCxrbMa
         Le0nuE9DpVnESzwNZt4PcW+b9ua4R0ij3R4kIyyQqSnwOuDo8GoRztBs2bw0prDauxli
         jWHfn0EJiFh9mrPyDGGKBYwY9Ww9HyxIx6qjcBgKJhU/hwmFAZe+HDAfGjRAdOaIfbtj
         YTmMliJtFs26Kk9w/3vJYfAQSaZq3CA3UtDrmllWnb53maQ/uyIvYQHnYS/jdVkTpjnT
         C6yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818335; x=1799423135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GYhlNqMSCpbueLEBNyYQ7r1ZTSB+131vsl1s3RH21uU=;
        b=lfRp4vVdfCRsYeftJ2wwkCyC4IX+JSbsCdQdivJrV1NYPLUwchbtM0sUeP4DpbNiv0
         MNAUYGEFRpSV9KQV4xNzb76OqJNBjymuJZeF7cgZI7kcbdMQnyb8xX280VN/HRa6p0f3
         loUeb2aIwHQOGlWeNtawhUQKESURrShu9tsEKshmk8ttqb3y3o1oei7bel/22n0cL8XU
         csbeYNIbS40zPQ5+/yFfF4oSPmXBtYyRLs1yzzkLfDhLM6twPAOyjeRXeyEXICwNrb4w
         NgUQ7wX6kQoCZkD/LugjswUWOUtKQcMPG+XVoNcbDVQA2kpopSGcfV2MG14EcJuq0xme
         fI0A==
X-Gm-Message-State: AB4q+uHK2+ZXFsQPQnAZZ3OqHMVsE4SHoIBD49TVqM/ifjfCZrvqcWjA
	v3rLDmIRsrN+6nRDi+ogUeLst1CEtp6iutrZdYr7RDUkWezPn4N8/bLzw0/y
X-Gm-Gg: AZFdTZeVK5sYJhdwcOcC0yDIpmZ7iGlatrF4do/QgjsPeX0mcaBAVRmV0XTSsas2U3U
	7kaPZPvgZrdRQSzHd9VJD4Elzz6fTUAjdENb5+rPb+R+T0K/BXQdzJZS8XDktZMbVn6f4Wyg62E
	siz23IXFxLw3WnrwqRIiEXDANL1JBW3a0z+TlS2ynrSlrKx5czLFsqM4uwCeI2zOqoFdwHVftQ+
	38IZTI1Nl6jfrEBfTlBVxp5hF6a47Pjto3LSq6mLURx/15beHRjllbM7xShZBSc72PCtZ8q0XyV
	e6IUmHlmT6VnMf9LC2wCwPWby4SY/zVlPEmM0nOyshe2H1E92h928v8wCMImcebJFfoEq77NwoS
	oyWhykWIcrbcBZKOh4pGKBlHFKVqYJQ/aOhYTh5D3NGR8sQbFIA0tvJCHPKbnJsMDPIBuNhu5qX
	o4UYOUWlHUY5MpPvXzJ1AHF5dCTeSmnSm7YLw+isJ4ZUlLJva6F6oz1bpNCLJ4Ldbku50dK26mK
	RvTfGC/ynqkvytpBzRgJlB4ubM6pvYD1DEJ9NaoW4UECvuKXz2RTvyj4hyRk1hnHkBoDj31iu0N
	7OneStxhtvef9FW5lam3iErAZ1mW9eTgSb6J0hmt+eVEQ3yruaZD8PYidWvRVQ==
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr48174807eec.25.1798818335340;
        Fri, 01 Jan 2027 07:45:35 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm103855842eec.16.2027.01.01.07.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:45:34 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: robh@kernel.org,
	tomeu@tomeuvizoso.net,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 1/2] accel: ethosu: Fix race between job timeout and completion
Date: Fri,  1 Jan 2027 22:45:28 +0700
Message-ID: <20270101154528.696486-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <sashiko-outbox-294824@kernel.org>
References: <20270101152414.685388-1-congthanh.ml.2509@gmail.com> <20270101152414.685388-2-congthanh.ml.2509@gmail.com> <sashiko-outbox-294824@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 01 Jan 2027 15:37:58 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can leaving dev->irq enabled after synchronize_irq() still allow a late IRQ
> to perform unclocked MMIO during pm_runtime_force_suspend()?

This race is not new: the current code also power cycles the NPU with the
IRQ enabled. Patch 2 avoids the power cycle unless the soft reset fails.

Disabling the IRQ is what v1 did, and it led to the enable_irq() issue you
reported there.
