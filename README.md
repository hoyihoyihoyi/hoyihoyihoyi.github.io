# 健康营养个性化测评系统

## 项目简介

这是一个健康营养个性化测评系统，用户可以通过回答一系列问题，获取个性化的营养建议和BMI分析结果。系统具有良好的用户体验和响应式设计，适配各种设备屏幕。

## 功能特点

- 12道测评题目，包括填空题、单选题、多选题和排序题
- 实时表单验证，确保用户输入有效
- BMI计算功能，并通过图表直观展示结果
- 个性化健康建议生成
- 响应式设计，适配移动端和桌面端
- 精美的UI设计和流畅的交互体验

## 如何运行

### 方法一：直接打开HTML文件

1. 找到项目目录中的 `index.html` 文件
2. 双击该文件，系统会自动在默认浏览器中打开
3. 开始使用测评系统

### 方法二：使用本地服务器（推荐）

使用本地服务器可以避免一些浏览器的跨域限制，提供更好的体验。

#### 使用Python内置服务器

```bash
# Python 3
python3 -m http.server 8000

# Python 2
python -m SimpleHTTPServer 8000
```

#### 使用Node.js的http-server

```bash
# 首先安装http-server
npm install -g http-server

# 然后在项目目录中运行
http-server -p 8000
```

#### 使用PHP内置服务器

```bash
php -S localhost:8000
```

启动服务器后，在浏览器中访问 `http://localhost:8000` 即可。

## 部署到生产环境

### 静态网站托管

1. **GitHub Pages**
   - 将项目上传到GitHub仓库
   - 在仓库设置中启用GitHub Pages
   - 选择分支和目录，点击保存

2. **Netlify**
   - 注册Netlify账号
   - 连接GitHub仓库或直接上传项目文件
   - 点击部署按钮，等待部署完成

3. **Vercel**
   - 注册Vercel账号
   - 导入项目仓库或上传项目文件
   - 点击部署按钮

4. **阿里云OSS/腾讯云COS**
   - 创建云存储桶
   - 上传项目文件
   - 配置静态网站托管功能
   - 获取访问域名

### 自定义域名

1. 在域名注册商处购买域名
2. 在DNS管理中添加CNAME记录，指向托管服务提供的域名
3. 在托管服务中配置自定义域名
4. 等待DNS生效（通常需要几分钟到几小时）

## 数据收集与处理

目前系统在前端本地处理数据，所有用户数据仅存储在用户浏览器中。如需收集用户数据，可以：

1. 修改 `submitForm()` 函数，添加数据发送逻辑
   ```javascript
   function submitForm() {
       // 停止计时器
       const timeSpent = stopTimer();
       
       // 收集所有答案
       const formData = {
           answers: userAnswers,
           timeSpent: timeSpent,
           submittedAt: new Date().toISOString()
       };
       
       // 计算BMI
       const bmi = calculateBMI(userAnswers.weight, userAnswers.height);
       
       // 发送数据到服务器
       fetch('https://your-api-endpoint.com/submit', {
           method: 'POST',
           headers: {
               'Content-Type': 'application/json'
           },
           body: JSON.stringify(formData)
       })
       .then(response => response.json())
       .then(data => {
           console.log('数据发送成功:', data);
           // 显示结果弹窗
           showResults(bmi);
       })
       .catch(error => {
           console.error('数据发送失败:', error);
           // 即使发送失败也显示结果
           showResults(bmi);
       });
   }
   ```

2. 后端API开发（需要后端开发知识）
   - 创建接收和处理数据的API端点
   - 设计数据库结构存储用户数据
   - 实现数据验证和安全处理逻辑

## 自定义与扩展

### 修改题目内容

编辑 `questions` 数组，修改题目类型、选项和验证规则：

```javascript
const questions = [
    {
        id: 1,
        type: 'fill', // 题目类型：fill(填空), single(单选), multiple(多选), sort(排序)
        title: '您的姓名',
        placeholder: '请输入您的姓名',
        required: true
    },
    // 其他题目...
];
```

### 修改样式

1. **修改颜色**
   编辑 `tailwind.config.js` 中的 `colors` 配置：
   ```javascript
   colors: {
       primary: '#4F46E5', // 主色调
       secondary: '#10B981', // 次要色调
       accent: '#F59E0B', // 强调色
       // 其他颜色...
   }
   ```

2. **修改字体**
   编辑 `tailwind.config.js` 中的 `fontFamily` 配置：
   ```javascript
   fontFamily: {
       sans: ['Inter', 'system-ui', 'sans-serif'],
       // 其他字体...
   }
   ```

### 添加新功能

1. **添加更多图表**
   使用Chart.js添加更多数据可视化图表：
   ```javascript
   function createNewChart(data, elementId) {
       const ctx = document.getElementById(elementId).getContext('2d');
       new Chart(ctx, {
           type: 'bar', // 或其他图表类型
           data: data,
           options: {
               // 配置选项
           }
       });
   }
   ```

2. **添加分享功能**
   ```javascript
   function shareResults() {
       if (navigator.share) {
           navigator.share({
               title: '我的健康营养测评结果',
               text: `我的BMI指数是${bmi.toFixed(1)}，快来试试吧！`,
               url: window.location.href
           });
       } else {
           // 复制链接到剪贴板
           navigator.clipboard.writeText(window.location.href);
           alert('链接已复制到剪贴板');
       }
   }
   ```

## 浏览器兼容性

系统支持所有现代浏览器的最新版本：
- Chrome (推荐)
- Firefox
- Safari
- Edge

不支持IE浏览器。

## 性能优化

1. **图片优化**
   - 使用适当尺寸和格式的图片
   - 考虑使用WebP格式
   - 实现懒加载

2. **代码优化**
   - 压缩HTML、CSS和JavaScript文件
   - 减少HTTP请求
   - 使用CDN加载第三方库

3. **缓存策略**
   - 设置适当的缓存头
   - 使用Service Worker缓存静态资源

## 安全考虑

1. **表单验证**
   - 前端验证仅提高用户体验，后端必须重新验证所有数据
   - 防止XSS攻击，对用户输入进行过滤

2. **数据保护**
   - 遵循相关数据保护法规（如GDPR、个人信息保护法）
   - 明确的隐私政策
   - 加密敏感数据

## 故障排除

### 页面无法加载
- 检查文件路径是否正确
- 确认服务器是否正常运行
- 查看浏览器控制台是否有错误信息

### 功能不正常
- 清除浏览器缓存和Cookie
- 尝试使用不同的浏览器
- 检查JavaScript控制台错误

### 移动端显示问题
- 确认响应式设计是否正确实现
- 测试不同屏幕尺寸
- 检查触摸事件是否正常工作

## 联系与支持

如有任何问题或建议，请联系：[your-email@example.com]

## 许可证

[MIT License](LICENSE)